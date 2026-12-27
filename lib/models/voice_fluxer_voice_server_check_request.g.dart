// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_fluxer_voice_server_check_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoiceFluxerVoiceServerCheckRequest _$VoiceFluxerVoiceServerCheckRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('VoiceFluxerVoiceServerCheckRequest', json, (
  $checkedConvert,
) {
  final val = VoiceFluxerVoiceServerCheckRequest(
    connectionId: $checkedConvert('connection_id', (v) => v as String? ?? ''),
    endpoint: $checkedConvert('endpoint', (v) => v as String? ?? ''),
  );
  return val;
}, fieldKeyMap: const {'connectionId': 'connection_id'});

Map<String, dynamic> _$VoiceFluxerVoiceServerCheckRequestToJson(
  VoiceFluxerVoiceServerCheckRequest instance,
) => <String, dynamic>{
  'connection_id': instance.connectionId,
  'endpoint': instance.endpoint,
};
