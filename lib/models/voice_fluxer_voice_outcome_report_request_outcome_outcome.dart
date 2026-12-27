// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

/// How the session ended
@JsonEnum()
enum VoiceFluxerVoiceOutcomeReportRequestOutcomeOutcome {
  @JsonValue('ended')
  ended('ended'),
  @JsonValue('media_unreachable')
  mediaUnreachable('media_unreachable'),
  @JsonValue('csp_blocked')
  cspBlocked('csp_blocked'),
  @JsonValue('dave_control')
  daveControl('dave_control'),
  @JsonValue('removed')
  removed('removed'),
  @JsonValue('over_limit')
  overLimit('over_limit'),
  @JsonValue('token_rejected')
  tokenRejected('token_rejected'),
  @JsonValue('server_shutdown')
  serverShutdown('server_shutdown'),
  @JsonValue('chunk_load_failed')
  chunkLoadFailed('chunk_load_failed'),
  @JsonValue('transport_lost')
  transportLost('transport_lost'),
  @JsonValue('channel_full')
  channelFull('channel_full'),
  @JsonValue('engine_unavailable')
  engineUnavailable('engine_unavailable'),
  @JsonValue('voice_engine_stopped')
  voiceEngineStopped('voice_engine_stopped'),
  @JsonValue('session_expired')
  sessionExpired('session_expired'),
  @JsonValue('media_stalled')
  mediaStalled('media_stalled'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const VoiceFluxerVoiceOutcomeReportRequestOutcomeOutcome(this.json);

  factory VoiceFluxerVoiceOutcomeReportRequestOutcomeOutcome.fromJson(
    String json,
  ) => values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;

  String toJson() => json ?? 'null';

  @override
  String toString() => json ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<VoiceFluxerVoiceOutcomeReportRequestOutcomeOutcome>
  get $valuesDefined => values.where((value) => value != $unknown).toList();
}
