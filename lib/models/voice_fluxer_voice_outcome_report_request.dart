// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'json_nullable.dart';

import 'fluxer_voice_client_os_schema.dart';
import 'voice_fluxer_voice_outcome_report_qoe.dart';
import 'voice_fluxer_voice_outcome_report_request_engine_engine.dart';
import 'voice_fluxer_voice_outcome_report_request_host_exit_host_exit.dart';
import 'voice_fluxer_voice_outcome_report_request_native_stop_native_stop.dart';
import 'voice_fluxer_voice_outcome_report_request_native_unavailable_native_unavailable.dart';
import 'voice_fluxer_voice_outcome_report_request_outcome_outcome.dart';

part 'voice_fluxer_voice_outcome_report_request.g.dart';

@JsonSerializable(constructor: '_')
class VoiceFluxerVoiceOutcomeReportRequest {
  VoiceFluxerVoiceOutcomeReportRequest({
    required this.connectionId,
    required this.engine,
    required this.nativeUnavailable,
    required this.nativeStop,
    required this.hostExit,
    required this.outcome,
    required this.os,
    required this.appVersion,
    required this.desktopVersion,
    JsonNullable<VoiceFluxerVoiceOutcomeReportQoe> qoe =
        const JsonNullable<VoiceFluxerVoiceOutcomeReportQoe>.undefined(),
  }) : qoe = qoe,
       qoeValue = qoe.value,
       _qoePresent = qoe.isPresent;

  const VoiceFluxerVoiceOutcomeReportRequest._({
    required this.connectionId,
    required this.engine,
    required this.nativeUnavailable,
    required this.nativeStop,
    required this.hostExit,
    required this.outcome,
    required this.os,
    required this.appVersion,
    required this.desktopVersion,
    this.qoeValue,
  }) : qoe = const JsonNullable<VoiceFluxerVoiceOutcomeReportQoe>.undefined(),
       _qoePresent = false;
  factory VoiceFluxerVoiceOutcomeReportRequest.patch(
    Map<String, Object?> json,
  ) => VoiceFluxerVoiceOutcomeReportRequest.fromJson(json);

  factory VoiceFluxerVoiceOutcomeReportRequest.fromJson(
    Map<String, Object?> json,
  ) {
    final value = _$VoiceFluxerVoiceOutcomeReportRequestFromJson(json);
    return VoiceFluxerVoiceOutcomeReportRequest(
      connectionId: value.connectionId,
      engine: value.engine,
      nativeUnavailable: value.nativeUnavailable,
      nativeStop: value.nativeStop,
      hostExit: value.hostExit,
      outcome: value.outcome,
      os: value.os,
      appVersion: value.appVersion,
      desktopVersion: value.desktopVersion,
      qoe: json.containsKey('qoe')
          ? JsonNullable<VoiceFluxerVoiceOutcomeReportQoe>.of(value.qoeValue)
          : const JsonNullable<VoiceFluxerVoiceOutcomeReportQoe>.undefined(),
    );
  }

  /// The voice connection the report is about, as given in its join grant. It is checked once against the grants of the caller and is not kept with the counts
  @JsonKey(name: 'connection_id', defaultValue: '')
  final String connectionId;

  /// The voice engine that ran the session
  @JsonKey(
    defaultValue: VoiceFluxerVoiceOutcomeReportRequestEngineEngine.$unknown,
  )
  final VoiceFluxerVoiceOutcomeReportRequestEngineEngine engine;

  /// Why the native engine was not used, or stopped during the session
  @JsonKey(includeIfNull: true, name: 'native_unavailable')
  final VoiceFluxerVoiceOutcomeReportRequestNativeUnavailableNativeUnavailable?
  nativeUnavailable;

  /// How the native voice host stopped
  @JsonKey(includeIfNull: true, name: 'native_stop')
  final VoiceFluxerVoiceOutcomeReportRequestNativeStopNativeStop? nativeStop;

  /// Class of the voice host exit code
  @JsonKey(includeIfNull: true, name: 'host_exit')
  final VoiceFluxerVoiceOutcomeReportRequestHostExitHostExit? hostExit;

  /// How the session ended
  @JsonKey(
    defaultValue: VoiceFluxerVoiceOutcomeReportRequestOutcomeOutcome.$unknown,
  )
  final VoiceFluxerVoiceOutcomeReportRequestOutcomeOutcome outcome;

  /// Operating system of the client
  @JsonKey(defaultValue: FluxerVoiceClientOsSchema.$unknown)
  final FluxerVoiceClientOsSchema os;

  /// Build version of the app
  @JsonKey(name: 'app_version', defaultValue: '')
  final String appVersion;

  /// Version of the desktop app, null outside the desktop app
  @JsonKey(includeIfNull: true, name: 'desktop_version')
  final String? desktopVersion;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<VoiceFluxerVoiceOutcomeReportQoe> qoe;
  @JsonKey(includeIfNull: false, name: 'qoe')
  final VoiceFluxerVoiceOutcomeReportQoe? qoeValue;
  final bool _qoePresent;

  Map<String, Object?> toJson() {
    final json = _$VoiceFluxerVoiceOutcomeReportRequestToJson(this);
    if (_qoePresent) {
      json.putIfAbsent('qoe', () => qoeValue);
    }
    return json;
  }
}
