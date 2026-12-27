// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_fluxer_voice_outcome_report_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoiceFluxerVoiceOutcomeReportRequest
_$VoiceFluxerVoiceOutcomeReportRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'VoiceFluxerVoiceOutcomeReportRequest',
  json,
  ($checkedConvert) {
    final val = VoiceFluxerVoiceOutcomeReportRequest._(
      connectionId: $checkedConvert('connection_id', (v) => v as String? ?? ''),
      engine: $checkedConvert(
        'engine',
        (v) => v == null
            ? VoiceFluxerVoiceOutcomeReportRequestEngineEngine.$unknown
            : VoiceFluxerVoiceOutcomeReportRequestEngineEngine.fromJson(
                v as String,
              ),
      ),
      nativeUnavailable: $checkedConvert(
        'native_unavailable',
        (v) => v == null
            ? null
            : VoiceFluxerVoiceOutcomeReportRequestNativeUnavailableNativeUnavailable.fromJson(
                v as String,
              ),
      ),
      nativeStop: $checkedConvert(
        'native_stop',
        (v) => v == null
            ? null
            : VoiceFluxerVoiceOutcomeReportRequestNativeStopNativeStop.fromJson(
                v as String,
              ),
      ),
      hostExit: $checkedConvert(
        'host_exit',
        (v) => v == null
            ? null
            : VoiceFluxerVoiceOutcomeReportRequestHostExitHostExit.fromJson(
                v as String,
              ),
      ),
      outcome: $checkedConvert(
        'outcome',
        (v) => v == null
            ? VoiceFluxerVoiceOutcomeReportRequestOutcomeOutcome.$unknown
            : VoiceFluxerVoiceOutcomeReportRequestOutcomeOutcome.fromJson(
                v as String,
              ),
      ),
      os: $checkedConvert(
        'os',
        (v) => v == null
            ? FluxerVoiceClientOsSchema.$unknown
            : FluxerVoiceClientOsSchema.fromJson(v as String),
      ),
      appVersion: $checkedConvert('app_version', (v) => v as String? ?? ''),
      desktopVersion: $checkedConvert('desktop_version', (v) => v as String?),
      qoeValue: $checkedConvert(
        'qoe',
        (v) => v == null
            ? null
            : VoiceFluxerVoiceOutcomeReportQoe.fromJson(
                v as Map<String, dynamic>,
              ),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'connectionId': 'connection_id',
    'nativeUnavailable': 'native_unavailable',
    'nativeStop': 'native_stop',
    'hostExit': 'host_exit',
    'appVersion': 'app_version',
    'desktopVersion': 'desktop_version',
    'qoeValue': 'qoe',
  },
);

Map<String, dynamic> _$VoiceFluxerVoiceOutcomeReportRequestToJson(
  VoiceFluxerVoiceOutcomeReportRequest instance,
) => <String, dynamic>{
  'connection_id': instance.connectionId,
  'engine': instance.engine,
  'native_unavailable': instance.nativeUnavailable,
  'native_stop': instance.nativeStop,
  'host_exit': instance.hostExit,
  'outcome': instance.outcome,
  'os': instance.os,
  'app_version': instance.appVersion,
  'desktop_version': instance.desktopVersion,
  'qoe': ?instance.qoeValue,
};
