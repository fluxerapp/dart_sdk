// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

/// How the native voice host stopped
@JsonEnum()
enum VoiceFluxerVoiceOutcomeReportRequestNativeStopNativeStop {
  @JsonValue('port_closed')
  portClosed('port_closed'),
  @JsonValue('host_exited')
  hostExited('host_exited'),
  @JsonValue('host_failed')
  hostFailed('host_failed'),
  @JsonValue('message_error')
  messageError('message_error'),
  @JsonValue('connect_rejected')
  connectRejected('connect_rejected'),
  @JsonValue('host_unavailable')
  hostUnavailable('host_unavailable'),
  @JsonValue('event_overflow')
  eventOverflow('event_overflow'),
  @JsonValue('command_overflow')
  commandOverflow('command_overflow'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const VoiceFluxerVoiceOutcomeReportRequestNativeStopNativeStop(this.json);

  factory VoiceFluxerVoiceOutcomeReportRequestNativeStopNativeStop.fromJson(
    String json,
  ) => values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;

  String toJson() => json ?? 'null';

  @override
  String toString() => json ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<VoiceFluxerVoiceOutcomeReportRequestNativeStopNativeStop>
  get $valuesDefined => values.where((value) => value != $unknown).toList();
}
