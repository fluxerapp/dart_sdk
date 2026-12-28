// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fluxer_voice_assignment_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FluxerVoiceAssignmentResponse _$FluxerVoiceAssignmentResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('FluxerVoiceAssignmentResponse', json, ($checkedConvert) {
  final val = FluxerVoiceAssignmentResponse(
    enabled: $checkedConvert('enabled', (v) => v as bool? ?? false),
    soundboard: $checkedConvert('soundboard', (v) => v as bool? ?? false),
  );
  return val;
});

Map<String, dynamic> _$FluxerVoiceAssignmentResponseToJson(
  FluxerVoiceAssignmentResponse instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'soundboard': instance.soundboard,
};
