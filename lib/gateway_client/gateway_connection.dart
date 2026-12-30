import 'dart:async';
import 'dart:convert';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import 'package:fluxer_dart/gateway_client/gateway_websocket_connect.dart';

import 'package:fluxer_dart/gateway/gateway_api.dart';
import 'package:fluxer_dart/gateway_client/event_parser.dart';
import 'package:fluxer_dart/gateway_client/gateway_close_code.dart';
import 'package:fluxer_dart/gateway_client/gateway_event.dart';
import 'package:fluxer_dart/gateway_client/gateway_models.dart';
import 'package:fluxer_dart/gateway_client/gateway_opcodes.dart';
import 'package:fluxer_dart/gateway_client/gateway_types.dart';
import 'package:fluxer_dart/gateway_client/heartbeat_manager.dart';
import 'package:fluxer_dart/gateway_client/session_manager.dart';
import 'package:zstd_dart/zstd_dart.dart';

const Duration kGatewayMinReconnect = Duration(milliseconds: 1000);
const Duration kGatewayMaxReconnect = Duration(seconds: 10);
const int kGatewayReconnectSpreadMs = 2000;
const double kGatewayReconnectJitterFactor = 0.25;
const Duration kGatewayLivenessTimeout = Duration(seconds: 3);
const int kGatewayWorkerFrameBytes = 32 * 1024;
const int kGatewayMaxReadyParseFailures = 3;
const int kGatewayMaxDroppedResumes = 3;
const Duration kGatewaySlowReadyGrace = Duration(seconds: 75);

final Converter<List<int>, Object?> _utf8JsonDecoder = utf8.decoder.fuse(
  json.decoder,
);

typedef GatewayFrame = ({
  int op,
  int? s,
  String? t,
  Object? d,
  GatewayEvent? event,
});

typedef GatewayReadyPreparer = Object? Function(ReadyEvent ready);

GatewayFrame decodeGatewayFrame(
  Object data, {
  GatewayReadyPreparer? prepareReady,
}) {
  final Map<String, dynamic> payload =
      (data is String
              ? json.decode(data)
              : _utf8JsonDecoder.convert(data as List<int>))
          as Map<String, dynamic>;
  final int op = payload['op'] as int;
  final int? s = payload['s'] as int?;
  final Object? type = payload['t'];
  final Object? d = payload['d'];
  if (op != GatewayOpcodes.dispatch || type is! String) {
    return (op: op, s: s, t: type as String?, d: d, event: null);
  }
  const EventParser parser = EventParser();
  final GatewayEvent? event = switch (d) {
    final Map<String, dynamic> map => parser.parse(type, map),
    final List<dynamic> list => parser.parseList(type, list),
    _ => null,
  };
  return (
    op: op,
    s: s,
    t: type,
    d: null,
    event: prepareReady != null && event is ReadyEvent
        ? _prepareReadyEvent(event, prepareReady)
        : event,
  );
}

ReadyEvent _prepareReadyEvent(
  ReadyEvent event,
  GatewayReadyPreparer prepareReady,
) {
  try {
    return event.withPrepared(prepareReady(event));
  } catch (_) {
    return event;
  }
}

Future<GatewayFrame> _decodeGatewayFrameOnWorker(
  Object data,
  GatewayReadyPreparer? prepareReady,
) => Isolate.run(
  () => decodeGatewayFrame(data, prepareReady: prepareReady),
  debugName: 'gateway-frame',
);

Duration gatewayReconnectDelay({
  required int attempt,
  required double jitterUnit,
}) {
  final int step = attempt < 0 ? 0 : attempt;
  final int exponent = step > 16 ? 16 : step;
  final int baseMs = min(
    1000 * (1 << exponent),
    kGatewayMaxReconnect.inMilliseconds,
  );
  final double unit = jitterUnit.clamp(0.0, 1.0);
  final double jitter = (unit * 2 - 1) * baseMs * kGatewayReconnectJitterFactor;
  final int millis = (baseMs + jitter).round().clamp(
    kGatewayMinReconnect.inMilliseconds,
    kGatewayMaxReconnect.inMilliseconds,
  );
  return Duration(milliseconds: millis);
}

Duration gatewayReconnectSpreadDelay({required double spreadUnit}) {
  final int spread = (spreadUnit.clamp(0.0, 1.0) * kGatewayReconnectSpreadMs)
      .floor();
  return kGatewayMinReconnect + Duration(milliseconds: spread);
}

Duration gatewayServerReconnectDelay({required double spreadUnit}) {
  return Duration(
    milliseconds: (spreadUnit.clamp(0.0, 1.0) * kGatewayReconnectSpreadMs)
        .floor(),
  );
}

typedef GatewaySocketConnect =
    WebSocketChannel Function(Uri uri, {Map<String, String>? headers});

class GatewayCompressionStats {
  const GatewayCompressionStats({
    required this.frames,
    required this.wireBytes,
    required this.decompressedBytes,
    required this.compressionNegotiated,
  });

  final int frames;

  final int wireBytes;

  final int decompressedBytes;

  final bool compressionNegotiated;
}

class GatewayConnection {
  static const Duration webSocketReadyTimeout = Duration(seconds: 20);
  GatewayConnection({
    required String token,
    required Dio dio,
    String? gatewayUrl,
    GatewayIdentifyProperties? properties,
    GatewayPresence? presence,
    String compress = 'zstd-stream',
    int maxDecompressedMessageSize =
        ZstdStreamDecoder.defaultMaxDecompressedMessageSize,
    String? initialGuildId,
    int flags = 0,
    List<String> ignoredEvents = const <String>[],
    Future<void> Function(String name, Future<void> Function() body)?
    traceAsync,
    void Function(String name, void Function() body)? traceSync,
    double Function()? nextJitter,
    GatewaySocketConnect? openSocket,
    Duration resumeResponseTimeout = const Duration(seconds: 15),
    Duration helloTimeout = const Duration(seconds: 20),
    DateTime Function()? now,
    GatewayReadyPreparer? prepareReady,
  }) : _token = token,
       _dio = dio,
       _gatewayUrlOverride = gatewayUrl,
       _compress = compress,
       _maxDecompressedMessageSize = maxDecompressedMessageSize,
       _initialGuildId = initialGuildId,
       _flags = flags,
       _ignoredEvents = ignoredEvents,
       _traceAsync = traceAsync,
       _traceSync = traceSync,
       _properties =
           properties ??
           const GatewayIdentifyProperties(
             os: 'linux',
             browser: 'fluxeron',
             device: 'fluxer_dart',
           ),
       _presence = presence,
       _nextJitter = nextJitter ?? Random().nextDouble,
       _openSocket = openSocket ?? openGatewayWebSocket,
       _resumeResponseTimeout = resumeResponseTimeout,
       _helloTimeout = helloTimeout,
       _prepareReady = prepareReady,
       _now = now ?? DateTime.now,
       _session = SessionManager(now: now);

  String _token;
  final Dio _dio;
  final String? _gatewayUrlOverride;
  final String? _initialGuildId;
  final int _flags;
  final List<String> _ignoredEvents;
  final Future<void> Function(String name, Future<void> Function() body)?
  _traceAsync;
  final void Function(String name, void Function() body)? _traceSync;
  final String _compress;
  final int _maxDecompressedMessageSize;
  final GatewayIdentifyProperties _properties;
  GatewayPresence? _presence;
  final double Function() _nextJitter;
  final GatewaySocketConnect _openSocket;
  final Duration _resumeResponseTimeout;
  final Duration _helloTimeout;
  final DateTime Function() _now;
  final GatewayReadyPreparer? _prepareReady;

  final SessionManager _session;
  HeartbeatManager? _heartbeat;

  WebSocketChannel? _channel;
  StreamSubscription<dynamic>? _subscription;
  ZstdStreamDecoder? _zstdDecoder;
  ZstdStreamEncoder? _zstdEncoder;
  bool _handlingDecodeFailure = false;

  final StreamController<GatewayEvent> _eventController =
      StreamController<GatewayEvent>.broadcast();
  final StreamController<GatewayState> _stateController =
      StreamController<GatewayState>.broadcast();

  GatewayState _state = GatewayState.disconnected;
  int _reconnectAttempts = 0;
  bool _disposed = false;
  bool _reconnectSuspended = false;
  bool _reconnectThrottledByServer = false;
  String? _gatewayUrl;
  Timer? _reconnectTimer;
  Timer? _invalidSessionTimer;
  Timer? _resumeTimer;
  Timer? _helloTimer;
  DateTime? _identifiedAt;
  int _consecutiveDroppedResumes = 0;
  Completer<void>? _livenessAck;
  Future<void>? _connectInFlight;
  DateTime? _lastReconnectScheduledAt;
  int _connectGeneration = 0;
  Duration? _lastHeartbeatInterval;
  DateTime? _connectedAt;
  String? _readyLatitude;
  String? _readyLongitude;
  int _consecutiveDecodeFailureReconnects = 0;
  int _consecutiveReadyParseFailures = 0;
  bool _disableCompressionForNextConnection = false;
  late String _activeCompress;
  int _compressedFrames = 0;
  int _compressedWireBytes = 0;
  int _decompressedBytes = 0;
  bool _firstFrameSeen = false;
  bool _compressionNegotiated = false;

  Stream<GatewayEvent> get events => _eventController.stream;

  GatewayState get state => _state;

  Stream<GatewayState> get stateChanges => _stateController.stream;

  bool get isReconnectSuspended => _reconnectSuspended;

  DateTime? get lastAckAt => _session.lastAckAt;

  String? get sessionId => _session.sessionId;

  GatewayCompressionStats get compressionStats => GatewayCompressionStats(
    frames: _compressedFrames,
    wireBytes: _compressedWireBytes,
    decompressedBytes: _decompressedBytes,
    compressionNegotiated: _compressionNegotiated,
  );

  bool get isLikelyStale {
    final DateTime? ackAt = _session.lastAckAt;
    final DateTime? connectedAt = _connectedAt;
    final bool ackIsFromThisSocket =
        ackAt != null && (connectedAt == null || ackAt.isAfter(connectedAt));
    return computeIsLikelyStale(
      lastAckAt: ackIsFromThisSocket ? ackAt : null,
      heartbeatInterval: _lastHeartbeatInterval,
      connectedAt: connectedAt,
      now: _now(),
    );
  }

  static bool computeIsLikelyStale({
    required DateTime? lastAckAt,
    required Duration? heartbeatInterval,
    required DateTime? connectedAt,
    required DateTime now,
  }) {
    if (heartbeatInterval == null) {
      return false;
    }
    final Duration staleAfter = heartbeatInterval + const Duration(seconds: 15);
    if (lastAckAt != null) {
      return now.difference(lastAckAt) > staleAfter;
    }
    if (connectedAt == null) {
      return false;
    }
    return now.difference(connectedAt) > staleAfter;
  }

  Future<void> connect() {
    if (_disposed || _reconnectSuspended) {
      return Future<void>.value();
    }
    final Future<void>? inFlight = _connectInFlight;
    if (inFlight != null) {
      return inFlight;
    }
    final Future<void> attempt = _openConnection();
    _connectInFlight = attempt;
    return attempt.whenComplete(() {
      if (identical(_connectInFlight, attempt)) {
        _connectInFlight = null;
      }
    });
  }

  Future<void> _openConnection() async {
    final int generation = ++_connectGeneration;
    _cancelReconnectTimer();
    await _tearDownSocket();
    if (_disposed || generation != _connectGeneration) {
      return;
    }
    _setState(GatewayState.connecting);
    _heartbeat ??= HeartbeatManager(
      onSendHeartbeat: _sendHeartbeat,
      onTimeout: _onHeartbeatTimeout,
      toleratesMissingAck: () => _isReceivingReady,
    );
    try {
      await _traceAsyncPhase('gateway.ws.open', () async {
        _gatewayUrl = _gatewayUrlOverride ?? await _fetchGatewayUrl();
        if (generation != _connectGeneration) {
          return;
        }
        await _openWebSocket(_gatewayUrl!, generation: generation);
      });
    } catch (e) {
      if (generation != _connectGeneration) {
        return;
      }
      _setState(GatewayState.disconnected);
      _scheduleReconnect();
    }
  }

  Future<void> reconnectNow() async {
    if (_disposed) return;
    final Future<void>? inFlight = _connectInFlight;
    if (inFlight != null) {
      return inFlight;
    }
    if (_reconnectThrottledByServer && _reconnectTimer != null) {
      return;
    }
    _reconnectAttempts = 0;
    _connectGeneration++;
    _cancelReconnectTimer();
    await _tearDownSocket();
    if (_state == GatewayState.failed) {
      _setState(GatewayState.disconnected);
    }
    if (_disposed) {
      return;
    }
    await connect();
  }

  Future<void> restartConnect() {
    _connectInFlight = null;
    return reconnectNow();
  }

  void invalidateSession() {
    if (_disposed) {
      return;
    }
    _session.clear();
    if (_reconnectSuspended || _channel == null) {
      return;
    }
    _closeAndReconnect();
  }

  Future<void> _closeTransport() async {
    _cancelResumeTimer();
    _cancelHelloTimer();
    _heartbeat?.stop();
    await _subscription?.cancel();
    _subscription = null;
    await _channel?.sink.close(1000);
    _channel = null;
    _zstdDecoder?.dispose();
    _zstdDecoder = null;
    _zstdEncoder?.dispose();
    _zstdEncoder = null;
    _session.clear();
    _connectedAt = null;
  }

  Future<bool> verifyLiveness({
    Duration timeout = kGatewayLivenessTimeout,
  }) async {
    final WebSocketChannel? channel = _channel;
    final HeartbeatManager? heartbeat = _heartbeat;
    if (_disposed ||
        _state != GatewayState.connected ||
        channel == null ||
        heartbeat == null) {
      return false;
    }
    final Completer<void> ack = _livenessAck ??= Completer<void>();
    heartbeat.sendRequested();
    try {
      await ack.future.timeout(timeout);
      return true;
    } on TimeoutException {
      if (identical(_channel, channel) && _state == GatewayState.connected) {
        await reconnectNow();
      }
      return false;
    } finally {
      if (identical(_livenessAck, ack)) {
        _livenessAck = null;
      }
    }
  }

  Future<void> disconnect() async {
    _cancelReconnectTimer();
    _reconnectAttempts = 0;
    await _closeTransport();
    _setState(GatewayState.disconnected);
  }

  Future<void> suspend() async {
    if (_disposed) return;
    _reconnectSuspended = true;
    _cancelReconnectTimer();
    _reconnectAttempts = 0;
    _connectedAt = null;
    await _tearDownSocket();
    _setState(GatewayState.disconnected);
  }

  Future<void> unsuspendAndReconnect() async {
    if (_disposed) return;
    _reconnectSuspended = false;
    await reconnectNow();
  }

  Future<void> dispose() async {
    _disposed = true;
    _cancelReconnectTimer();
    await disconnect();
    await _eventController.close();
    await _stateController.close();
  }

  void updatePresence(GatewayPresence presence) {
    _presence = presence;
    if (_state != GatewayState.connected || _channel == null) {
      return;
    }
    _send({'op': GatewayOpcodes.presenceUpdate, 'd': presence.toJson()});
  }

  void sendLazyRequest({
    required Map<String, LazyRequestSubscription> subscriptions,
  }) {
    if (_state != GatewayState.connected || _channel == null) {
      return;
    }
    _send({
      'op': GatewayOpcodes.lazyRequest,
      'd': {
        'subscriptions': subscriptions.map(
          (key, value) => MapEntry(key, value.toJson()),
        ),
      },
    });
  }

  void requestGuildMembers({
    String? guildId,
    List<String>? guildIds,
    String? query,
    int? limit,
    List<String>? userIds,
    bool? presences,
    String? nonce,
  }) {
    if (_state != GatewayState.connected || _channel == null) {
      return;
    }
    final List<String> resolvedGuildIds =
        guildIds != null && guildIds.isNotEmpty
        ? guildIds.where((String id) => id.isNotEmpty).toSet().toList()
        : const <String>[];
    final Map<String, Object?> d = <String, Object?>{};
    if (resolvedGuildIds.isNotEmpty) {
      d['guild_ids'] = resolvedGuildIds;
    } else if (guildId != null && guildId.isNotEmpty) {
      d['guild_id'] = guildId;
    } else {
      return;
    }
    if (query != null) {
      d['query'] = query;
    }
    if (limit != null) {
      d['limit'] = limit;
    }
    if (userIds != null && userIds.isNotEmpty) {
      d['user_ids'] = userIds.toSet().toList();
    }
    if (presences != null) {
      d['presences'] = presences;
    }
    if (nonce != null) {
      d['nonce'] = nonce;
    }
    _send(<String, Object?>{'op': GatewayOpcodes.requestGuildMembers, 'd': d});
  }

  void setToken(String token) {
    if (token.isEmpty) {
      return;
    }
    _token = token;
  }

  void requestGuildCounts(List<String> guildIds) {
    if (_state != GatewayState.connected || _channel == null) {
      return;
    }
    final List<String> uniqueIds = guildIds
        .where((String id) => id.isNotEmpty)
        .toSet()
        .toList();
    if (uniqueIds.isEmpty) {
      return;
    }
    _send(<String, Object?>{
      'op': GatewayOpcodes.requestGuildCounts,
      'd': <String, Object?>{'guild_ids': uniqueIds},
    });
  }

  bool requestSoundboardSounds(Iterable<String> guildIds) {
    final List<String> uniqueIds = guildIds
        .where((String id) => id.isNotEmpty)
        .toSet()
        .toList();
    if (_state != GatewayState.connected ||
        _channel == null ||
        uniqueIds.isEmpty) {
      return false;
    }
    _send(<String, Object?>{
      'op': GatewayOpcodes.requestSoundboardSounds,
      'd': <String, Object?>{'guild_ids': uniqueIds},
    });
    return true;
  }

  void requestChannelMemberCounts({
    required String guildId,
    required List<String> channelIds,
    String? nonce,
  }) {
    if (_state != GatewayState.connected || _channel == null) {
      return;
    }
    if (guildId.isEmpty) {
      return;
    }
    final List<String> uniqueIds = channelIds
        .where((String id) => id.isNotEmpty)
        .toSet()
        .toList();
    if (uniqueIds.isEmpty) {
      return;
    }
    final Map<String, Object?> d = <String, Object?>{
      'guild_id': guildId,
      'channel_ids': uniqueIds,
    };
    if (nonce != null) {
      d['nonce'] = nonce;
    }
    _send(<String, Object?>{
      'op': GatewayOpcodes.requestChannelMemberCounts,
      'd': d,
    });
  }

  void requestForumUnreads({
    required String guildId,
    required String channelId,
    required Map<String, String> ackMessageIds,
  }) {
    if (_state != GatewayState.connected || _channel == null) {
      return;
    }
    if (guildId.isEmpty || channelId.isEmpty || ackMessageIds.isEmpty) {
      return;
    }
    _send(<String, Object?>{
      'op': GatewayOpcodes.requestForumUnreads,
      'd': <String, Object?>{
        'guild_id': guildId,
        'channel_id': channelId,
        'threads': <Map<String, String>>[
          for (final MapEntry<String, String> entry in ackMessageIds.entries)
            <String, String>{
              'thread_id': entry.key,
              'ack_message_id': entry.value,
            },
        ],
      },
    });
  }

  bool supportsFluxerVoice = false;

  bool updateVoiceState(GatewayVoiceStateUpdate update) {
    if (_state != GatewayState.connected || _channel == null) {
      return false;
    }
    final Map<String, Object?> data = update.toJson();
    if (_readyLatitude case final String latitude) {
      data.putIfAbsent('latitude', () => latitude);
    }
    if (_readyLongitude case final String longitude) {
      data.putIfAbsent('longitude', () => longitude);
    }
    final bool joins =
        update.connectionId == null ||
        update.p2p == false ||
        update.renewsGrant;
    if (supportsFluxerVoice && joins && update.channelId != null) {
      data['fluxer_voice'] = true;
    }
    _send({'op': GatewayOpcodes.voiceStateUpdate, 'd': data});
    return true;
  }

  bool createStream({String? guildId, required String channelId}) {
    return _sendStream(GatewayOpcodes.streamCreate, <String, Object?>{
      'type': guildId == null ? 'call' : 'guild',
      'guild_id': guildId,
      'channel_id': channelId,
    });
  }

  bool deleteStream(String streamKey) {
    return _sendStream(GatewayOpcodes.streamDelete, <String, Object?>{
      'stream_key': streamKey,
    });
  }

  bool watchStream(String streamKey) {
    return _sendStream(GatewayOpcodes.streamWatch, <String, Object?>{
      'stream_key': streamKey,
    });
  }

  bool pingStream(String streamKey) {
    return _sendStream(GatewayOpcodes.streamPing, <String, Object?>{
      'stream_key': streamKey,
    });
  }

  bool _sendStream(int opcode, Map<String, Object?> data) {
    if (_state != GatewayState.connected || _channel == null) {
      return false;
    }
    _send({'op': opcode, 'd': data});
    return true;
  }

  bool sendVoiceSignal({
    String? guildId,
    required String channelId,
    required String to,
    required Map<String, Object?> data,
  }) {
    if (_state != GatewayState.connected || _channel == null) {
      return false;
    }
    _send({
      'op': GatewayOpcodes.voiceSignal,
      'd': <String, Object?>{
        'guild_id': guildId,
        'channel_id': channelId,
        'to': to,
        'data': data,
      },
    });
    return true;
  }

  Map<String, String>? _webSocketHeaders() {
    final String? userAgent =
        _trimmedHeader(_dio.options.headers['User-Agent']) ??
        _trimmedHeader(_properties.userAgent);
    if (userAgent == null) {
      return null;
    }
    return <String, String>{'User-Agent': userAgent};
  }

  String? _trimmedHeader(Object? value) {
    if (value is! String) {
      return null;
    }
    final String trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  Future<String> _fetchGatewayUrl() async {
    final baseUrl = _dio.options.baseUrl;
    if (baseUrl.isNotEmpty) {
      final uri = Uri.parse(baseUrl);
      if (uri.host.isNotEmpty) {
        final gwHost = uri.host.replaceFirst('api.', 'gateway.');
        return 'wss://$gwHost';
      }
    }

    final api = GatewayApi(_dio);
    final response = await api.getGatewayBot();
    return response.url;
  }

  Future<void> _openWebSocket(String url, {required int generation}) async {
    final disableCompression = _disableCompressionForNextConnection;
    _disableCompressionForNextConnection = false;
    _activeCompress = disableCompression ? 'none' : _compress;
    _handlingDecodeFailure = false;
    _compressedFrames = 0;
    _compressedWireBytes = 0;
    _decompressedBytes = 0;
    _firstFrameSeen = false;
    _compressionNegotiated = false;
    _zstdDecoder?.dispose();
    _zstdDecoder = _activeCompress == 'zstd-stream'
        ? ZstdStreamDecoder(
            maxDecompressedMessageSize: _maxDecompressedMessageSize,
          )
        : null;
    _zstdEncoder?.dispose();
    _zstdEncoder = _activeCompress == 'zstd-stream'
        ? ZstdStreamEncoder()
        : null;

    final streamQuery = _activeCompress == 'zstd-stream' ? '&stream=1' : '';
    final wsUrl = Uri.parse(
      '$url?v=1&encoding=json&compress=$_activeCompress$streamQuery',
    );
    final WebSocketChannel channel = _openSocket(
      wsUrl,
      headers: _webSocketHeaders(),
    );
    _channel = channel;
    try {
      await channel.ready.timeout(
        webSocketReadyTimeout,
        onTimeout: () {
          throw TimeoutException(
            'Gateway WebSocket handshake timed out after '
            '${webSocketReadyTimeout.inSeconds}s',
          );
        },
      );
    } catch (_) {
      if (identical(_channel, channel)) {
        await _tearDownSocket();
      }
      rethrow;
    }
    if (generation != _connectGeneration || !identical(_channel, channel)) {
      await _closeChannel(channel);
      if (generation != _connectGeneration) {
        return;
      }
      throw StateError('Gateway socket was closed during the handshake');
    }
    _subscription = channel.stream.listen(
      _onMessage,
      onError: _onError,
      onDone: _onDone,
    );
    _startHelloTimer();
  }

  Future<void> _onMessage(dynamic raw) async {
    final Object data;
    if (raw is Uint8List) {
      _recordFirstFrameType(compressed: true);
      _compressedFrames++;
      _compressedWireBytes += raw.length;
      try {
        final decoder = _zstdDecoder;
        if (decoder == null) {
          throw const ZstdStreamException(
            'Received compressed data without a streaming decoder',
          );
        }
        final Uint8List decompressed = decoder.feed(raw);
        _decompressedBytes += decompressed.length;
        data = decompressed;
      } on ZstdException catch (error, stackTrace) {
        await _handleDecodeFailure(error, stackTrace);
        return;
      }
    } else if (raw is String) {
      _recordFirstFrameType(compressed: false);
      data = raw;
    } else {
      return;
    }

    final int size = data is String ? data.length : (data as Uint8List).length;
    if (size < kGatewayWorkerFrameBytes) {
      final GatewayFrame frame;
      try {
        frame = decodeGatewayFrame(data, prepareReady: _prepareReady);
      } catch (error, stackTrace) {
        await _handleMalformedFrame(error, stackTrace);
        return;
      }
      _handleFrame(frame);
      return;
    }
    final StreamSubscription<dynamic>? subscription = _subscription;
    subscription?.pause();
    try {
      final GatewayFrame frame;
      try {
        frame = await _decodeGatewayFrameOnWorkerWithFallback(data);
      } catch (error, stackTrace) {
        if (!_disposed && identical(subscription, _subscription)) {
          await _handleMalformedFrame(error, stackTrace);
        }
        return;
      }
      if (_disposed || !identical(subscription, _subscription)) {
        return;
      }
      _handleFrame(frame);
    } finally {
      subscription?.resume();
    }
  }

  Future<GatewayFrame> _decodeGatewayFrameOnWorkerWithFallback(
    Object data,
  ) async {
    final GatewayReadyPreparer? prepareReady = _prepareReady;
    if (prepareReady == null) {
      return _decodeGatewayFrameOnWorker(data, null);
    }
    try {
      return await _decodeGatewayFrameOnWorker(data, prepareReady);
    } catch (_) {
      return _decodeGatewayFrameOnWorker(data, null);
    }
  }

  Future<void> _handleMalformedFrame(
    Object error,
    StackTrace stackTrace,
  ) async {
    if (_disposed) {
      return;
    }
    _reportError(error, stackTrace);
    await _tearDownSocket();
    _scheduleReconnect();
  }

  void _handleFrame(GatewayFrame frame) {
    final int op = frame.op;
    final Object? d = frame.d;
    final int? s = frame.s;
    final String? t = frame.t;

    if (op != GatewayOpcodes.hello) {
      _session.noteActivity();
    }
    _session.updateSequence(s);

    switch (op) {
      case GatewayOpcodes.hello:
        _handleHello(d as Map<String, dynamic>);
      case GatewayOpcodes.heartbeatAck:
        _heartbeat?.ackReceived();
        _session.updateLastAck();
        _livenessAck?.complete();
        _livenessAck = null;
      case GatewayOpcodes.dispatch:
        if (_resumeTimer != null) {
          _startResumeTimer();
        }
        final GatewayEvent? event = frame.event;
        if (t != null && event != null) {
          _handleDispatch(t, event);
        }
      case GatewayOpcodes.heartbeat:
        _heartbeat?.sendRequested();
      case GatewayOpcodes.reconnect:
        _handleReconnect();
      case GatewayOpcodes.invalidSession:
        _handleInvalidSession(d as bool? ?? false);
      case GatewayOpcodes.gatewayError:
        _handleGatewayError(d as Map<String, dynamic>);
    }
  }

  void _recordFirstFrameType({required bool compressed}) {
    if (_firstFrameSeen) {
      return;
    }
    _firstFrameSeen = true;
    _compressionNegotiated = compressed;
  }

  Future<void> _handleDecodeFailure(
    ZstdException error,
    StackTrace stackTrace,
  ) async {
    if (_handlingDecodeFailure || _disposed) {
      return;
    }
    _handlingDecodeFailure = true;
    _reportError(error, stackTrace);
    _consecutiveDecodeFailureReconnects++;
    if (_consecutiveDecodeFailureReconnects >= 2) {
      _disableCompressionForNextConnection = true;
      _consecutiveDecodeFailureReconnects = 0;
    }
    await _tearDownSocket();
    _scheduleReconnect();
  }

  void _reportError(Object error, [StackTrace? stackTrace]) {
    if (!_eventController.isClosed) {
      _eventController.addError(error, stackTrace);
    }
  }

  void _onError(Object _) {
    _scheduleReconnect();
  }

  void handleSocketClosedForTest(int? closeCode) {
    _onSocketClosed(closeCode);
  }

  void _onDone() {
    _onSocketClosed(_channel?.closeCode);
  }

  void _onSocketClosed(int? closeCode) {
    final bool resumeWasPending = _resumeTimer != null;
    _cancelResumeTimer();
    _cancelHelloTimer();
    _heartbeat?.stop();
    if (resumeWasPending) {
      _consecutiveDroppedResumes++;
      final bool refusedByGateway = closeCode != null && closeCode >= 4000;
      if (refusedByGateway ||
          _consecutiveDroppedResumes >= kGatewayMaxDroppedResumes) {
        _consecutiveDroppedResumes = 0;
        _session.clear();
      }
    }

    _reconnectThrottledByServer =
        closeCode == GatewayCloseCode.rateLimited.code;
    if (closeCode != null) {
      final code = GatewayCloseCode.fromCode(closeCode);
      if (code != null && code.isFatal) {
        _session.clear();
        _cancelReconnectTimer();
        _setState(GatewayState.failed);
        return;
      }
      if (code == GatewayCloseCode.invalidSequence) {
        _session.clear();
      }
    }

    if (!_disposed) {
      _scheduleReconnect();
    }
  }

  void _handleHello(Map<String, dynamic> data) {
    _cancelHelloTimer();
    final intervalMs = data['heartbeat_interval'] as int;
    _lastHeartbeatInterval = Duration(milliseconds: intervalMs);
    _heartbeat!.start(Duration(milliseconds: intervalMs));

    if (_session.canResume) {
      _sendResume();
    } else {
      _session.clear();
      _sendIdentify();
    }
  }

  void _handleDispatch(String eventType, GatewayEvent event) {
    if (eventType == 'READY' && event is! ReadyEvent) {
      _handleReadyParseFailure(event);
      return;
    }
    if (eventType == 'READY' || eventType == 'RESUMED') {
      _consecutiveDecodeFailureReconnects = 0;
    }
    if (event is ReadyEvent) {
      _consecutiveReadyParseFailures = 0;
      _consecutiveDroppedResumes = 0;
      _identifiedAt = null;
      _session.setSession(event.sessionId);
      if (event.latitude case final String latitude) {
        _readyLatitude = latitude;
      }
      if (event.longitude case final String longitude) {
        _readyLongitude = longitude;
      }
      _reconnectAttempts = 0;
      _connectedAt = _now();
      _setState(GatewayState.connected);
    } else if (eventType == 'RESUMED') {
      _cancelResumeTimer();
      _consecutiveDroppedResumes = 0;
      _reconnectAttempts = 0;
      _connectedAt = _now();
      _setState(GatewayState.connected);
    }

    _eventController.add(event);
  }

  void _handleReadyParseFailure(GatewayEvent event) {
    final Object? parseError = event is UnknownGatewayEvent
        ? event.parseError
        : null;
    _reportError(
      StateError('READY could not be parsed: ${parseError ?? event}'),
    );
    _session.clear();
    _consecutiveReadyParseFailures++;
    if (_consecutiveReadyParseFailures >= kGatewayMaxReadyParseFailures) {
      _consecutiveReadyParseFailures = 0;
      _cancelReconnectTimer();
      unawaited(_tearDownSocket());
      _setState(GatewayState.failed);
      return;
    }
    _closeAndReconnect();
  }

  void _handleReconnect() {
    _closeAndReconnect(serverRequested: true);
  }

  void _handleInvalidSession(bool resumable) {
    final bool resumeRefused = !resumable && _resumeTimer != null;
    _cancelResumeTimer();
    if (!resumable) {
      _session.clear();
    }
    _invalidSessionTimer?.cancel();
    final int jitterMs = (_nextJitter() * 1000).round();
    if (resumeRefused) {
      _invalidSessionTimer = Timer(Duration(milliseconds: jitterMs), () {
        _invalidSessionTimer = null;
        if (!_disposed && _channel != null) {
          _sendIdentify();
        }
      });
      return;
    }
    final Duration delay = Duration(milliseconds: 2500 + jitterMs);
    _invalidSessionTimer = Timer(delay, () {
      _invalidSessionTimer = null;
      if (_disposed) {
        return;
      }
      _closeAndReconnect(serverRequested: true);
    });
  }

  void _handleGatewayError(Map<String, dynamic> data) {
    final Object? rawCode = data['code'];
    final String code = rawCode is String ? rawCode : rawCode.toString();
    final message = data['message'] as String;
    _eventController.add(
      GatewayErrorEvent(
        code: code,
        message: message,
        fluxerVoice: data['fluxer_voice'] == true,
      ),
    );
  }

  void _sendIdentify() {
    _identifiedAt = _now();
    _traceSyncPhase('gateway.identify', () {
      final payload = <String, Object?>{
        'token': _token,
        'properties': _properties.toJson(),
        'compress': _activeCompress,
      };
      if (_presence != null) {
        payload['presence'] = _presence!.toJson();
      }
      if (_flags != 0) {
        payload['flags'] = _flags;
      }
      if (_ignoredEvents.isNotEmpty) {
        payload['ignored_events'] = _ignoredEvents;
      }
      final String? initialGuildId = _initialGuildId;
      if (initialGuildId != null && initialGuildId.isNotEmpty) {
        payload['initial_guild_id'] = initialGuildId;
      }
      _send({'op': GatewayOpcodes.identify, 'd': payload});
    });
  }

  Future<void> _traceAsyncPhase(String name, Future<void> Function() body) {
    final Future<void> Function(String name, Future<void> Function() body)?
    traceAsync = _traceAsync;
    if (traceAsync == null) {
      return body();
    }
    return traceAsync(name, body);
  }

  void _traceSyncPhase(String name, void Function() body) {
    final void Function(String name, void Function() body)? traceSync =
        _traceSync;
    if (traceSync == null) {
      body();
      return;
    }
    traceSync(name, body);
  }

  void _sendResume() {
    _send({
      'op': GatewayOpcodes.resume,
      'd': {
        'token': _token,
        'session_id': _session.sessionId,
        'seq': _session.lastSequence,
      },
    });
    _startResumeTimer();
  }

  void _startResumeTimer() {
    _resumeTimer?.cancel();
    _resumeTimer = Timer(_resumeResponseTimeout, _onResumeTimeout);
  }

  void _onResumeTimeout() {
    _resumeTimer = null;
    if (_disposed) {
      return;
    }
    _session.clear();
    _closeAndReconnect();
  }

  void _cancelResumeTimer() {
    _resumeTimer?.cancel();
    _resumeTimer = null;
  }

  void _startHelloTimer() {
    _cancelHelloTimer();
    _helloTimer = Timer(_helloTimeout, () {
      _helloTimer = null;
      if (!_disposed) {
        _closeAndReconnect();
      }
    });
  }

  void _cancelHelloTimer() {
    _helloTimer?.cancel();
    _helloTimer = null;
  }

  bool get _isReceivingReady {
    final DateTime? identifiedAt = _identifiedAt;
    return identifiedAt != null &&
        _now().difference(identifiedAt) < kGatewaySlowReadyGrace;
  }

  void _sendHeartbeat() {
    _send({'op': GatewayOpcodes.heartbeat, 'd': _session.lastSequence});
  }

  void _send(Map<String, Object?> payload) {
    final channel = _channel;
    if (channel == null) return;

    final jsonPayload = jsonEncode(payload);
    if (_activeCompress == 'zstd-stream') {
      final encoder = _zstdEncoder;
      if (encoder == null) return;
      channel.sink.add(encoder.compress(utf8.encode(jsonPayload)));
      return;
    }
    channel.sink.add(jsonPayload);
  }

  void _onHeartbeatTimeout() {
    _closeAndReconnect();
  }

  void _closeAndReconnect({bool serverRequested = false}) {
    unawaited(_tearDownSocket());
    _scheduleReconnect(serverRequested: serverRequested);
  }

  Future<void> _tearDownSocket() async {
    _cancelResumeTimer();
    _cancelHelloTimer();
    _identifiedAt = null;
    _heartbeat?.stop();
    await _subscription?.cancel();
    _subscription = null;
    _zstdDecoder?.dispose();
    _zstdDecoder = null;
    _zstdEncoder?.dispose();
    _zstdEncoder = null;
    final WebSocketChannel? channel = _channel;
    _channel = null;
    if (channel != null) {
      unawaited(_closeChannel(channel));
    }
  }

  Future<void> _closeChannel(WebSocketChannel channel) async {
    try {
      await channel.sink
          .close(4000)
          .timeout(const Duration(seconds: 3), onTimeout: () {});
    } catch (_) {}
  }

  void _cancelReconnectTimer() {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _invalidSessionTimer?.cancel();
    _invalidSessionTimer = null;
  }

  void _scheduleReconnect({bool serverRequested = false}) {
    if (_disposed || _reconnectSuspended) return;
    if (_reconnectTimer != null) return;
    _invalidSessionTimer?.cancel();
    _invalidSessionTimer = null;
    _setState(GatewayState.reconnecting);
    final DateTime now = DateTime.now();
    final DateTime? last = _lastReconnectScheduledAt;
    final Duration delay;
    if (serverRequested) {
      delay = gatewayServerReconnectDelay(spreadUnit: _nextJitter());
    } else if (last != null && now.difference(last) < kGatewayMinReconnect) {
      delay = gatewayReconnectSpreadDelay(spreadUnit: _nextJitter());
    } else {
      _lastReconnectScheduledAt = now;
      delay = gatewayReconnectDelay(
        attempt: _reconnectAttempts,
        jitterUnit: _nextJitter(),
      );
      _reconnectAttempts++;
    }
    _reconnectTimer = Timer(delay, () {
      _reconnectTimer = null;
      _reconnectThrottledByServer = false;
      if (!_disposed && !_reconnectSuspended) {
        unawaited(connect());
      }
    });
  }

  void _setState(GatewayState newState) {
    if (_state == newState) return;
    _state = newState;
    _stateController.add(newState);
  }
}
