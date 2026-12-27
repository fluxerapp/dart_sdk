// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_fluxer_voice_server_check_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoiceFluxerVoiceServerCheckResponse
_$VoiceFluxerVoiceServerCheckResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('VoiceFluxerVoiceServerCheckResponse', json, (
      $checkedConvert,
    ) {
      final val = VoiceFluxerVoiceServerCheckResponse(
        status: $checkedConvert(
          'status',
          (v) => v == null
              ? VoiceFluxerVoiceServerCheckStatus.$unknown
              : VoiceFluxerVoiceServerCheckStatus.fromJson(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$VoiceFluxerVoiceServerCheckResponseToJson(
  VoiceFluxerVoiceServerCheckResponse instance,
) => <String, dynamic>{'status': instance.status};
