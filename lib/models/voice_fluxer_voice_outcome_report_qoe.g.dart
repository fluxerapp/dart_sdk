// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_fluxer_voice_outcome_report_qoe.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoiceFluxerVoiceOutcomeReportQoe _$VoiceFluxerVoiceOutcomeReportQoeFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'VoiceFluxerVoiceOutcomeReportQoe',
  json,
  ($checkedConvert) {
    final val = VoiceFluxerVoiceOutcomeReportQoe(
      mouthToEarP50Ms: $checkedConvert('mouth_to_ear_p50_ms', (v) => v as num?),
      mouthToEarP95Ms: $checkedConvert('mouth_to_ear_p95_ms', (v) => v as num?),
      concealmentRatio: $checkedConvert('concealment_ratio', (v) => v as num?),
      interruptionsPerMinute: $checkedConvert(
        'interruptions_per_minute',
        (v) => v as num?,
      ),
      freezesPerMinute: $checkedConvert('freezes_per_minute', (v) => v as num?),
      harmonicFps: $checkedConvert('harmonic_fps', (v) => v as num?),
      avOffsetP50Ms: $checkedConvert('av_offset_p50_ms', (v) => v as num?),
      avOutOfSyncRatio: $checkedConvert(
        'av_out_of_sync_ratio',
        (v) => v as num?,
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'mouthToEarP50Ms': 'mouth_to_ear_p50_ms',
    'mouthToEarP95Ms': 'mouth_to_ear_p95_ms',
    'concealmentRatio': 'concealment_ratio',
    'interruptionsPerMinute': 'interruptions_per_minute',
    'freezesPerMinute': 'freezes_per_minute',
    'harmonicFps': 'harmonic_fps',
    'avOffsetP50Ms': 'av_offset_p50_ms',
    'avOutOfSyncRatio': 'av_out_of_sync_ratio',
  },
);

Map<String, dynamic> _$VoiceFluxerVoiceOutcomeReportQoeToJson(
  VoiceFluxerVoiceOutcomeReportQoe instance,
) => <String, dynamic>{
  'mouth_to_ear_p50_ms': instance.mouthToEarP50Ms,
  'mouth_to_ear_p95_ms': instance.mouthToEarP95Ms,
  'concealment_ratio': instance.concealmentRatio,
  'interruptions_per_minute': instance.interruptionsPerMinute,
  'freezes_per_minute': instance.freezesPerMinute,
  'harmonic_fps': instance.harmonicFps,
  'av_offset_p50_ms': instance.avOffsetP50Ms,
  'av_out_of_sync_ratio': instance.avOutOfSyncRatio,
};
