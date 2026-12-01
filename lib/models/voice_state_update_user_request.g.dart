// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_state_update_user_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoiceStateUpdateUserRequest _$VoiceStateUpdateUserRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('VoiceStateUpdateUserRequest', json, ($checkedConvert) {
  final val = VoiceStateUpdateUserRequest(
    channelId: $checkedConvert('channel_id', (v) => v as SnowflakeType? ?? ''),
    suppress: $checkedConvert('suppress', (v) => v as bool?),
  );
  return val;
}, fieldKeyMap: const {'channelId': 'channel_id'});

Map<String, dynamic> _$VoiceStateUpdateUserRequestToJson(
  VoiceStateUpdateUserRequest instance,
) => <String, dynamic>{
  'channel_id': instance.channelId,
  'suppress': ?instance.suppress,
};
