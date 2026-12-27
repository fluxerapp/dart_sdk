// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

/// Voice server software of the server, livekit when omitted. A join token made for one backend refuses the other
@JsonEnum()
enum VoiceJoinRequestBackendBackend {
  @JsonValue('livekit')
  livekit('livekit'),
  @JsonValue('fluxer_voice')
  fluxerVoice('fluxer_voice'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const VoiceJoinRequestBackendBackend(this.json);

  factory VoiceJoinRequestBackendBackend.fromJson(String json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;

  String toJson() => json ?? 'null';

  @override
  String toString() => json ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<VoiceJoinRequestBackendBackend> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
