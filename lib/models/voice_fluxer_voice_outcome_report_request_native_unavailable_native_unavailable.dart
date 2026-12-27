// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

/// Why the native engine was not used, or stopped during the session
@JsonEnum()
enum VoiceFluxerVoiceOutcomeReportRequestNativeUnavailableNativeUnavailable {
  @JsonValue('old_shell')
  oldShell('old_shell'),
  @JsonValue('probe_failed')
  probeFailed('probe_failed'),
  @JsonValue('not_granted')
  notGranted('not_granted'),
  @JsonValue('host_refused')
  hostRefused('host_refused'),
  @JsonValue('host_timeout')
  hostTimeout('host_timeout'),
  @JsonValue('host_failed')
  hostFailed('host_failed'),
  @JsonValue('capabilities_invalid')
  capabilitiesInvalid('capabilities_invalid'),
  @JsonValue('dave_unavailable')
  daveUnavailable('dave_unavailable'),
  @JsonValue('engine_stopped')
  engineStopped('engine_stopped'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const VoiceFluxerVoiceOutcomeReportRequestNativeUnavailableNativeUnavailable(
    this.json,
  );

  factory VoiceFluxerVoiceOutcomeReportRequestNativeUnavailableNativeUnavailable.fromJson(
    String json,
  ) => values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;

  String toJson() => json ?? 'null';

  @override
  String toString() => json ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<
    VoiceFluxerVoiceOutcomeReportRequestNativeUnavailableNativeUnavailable
  >
  get $valuesDefined => values.where((value) => value != $unknown).toList();
}
