// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_state_update_self_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoiceStateUpdateSelfRequest _$VoiceStateUpdateSelfRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'VoiceStateUpdateSelfRequest',
  json,
  ($checkedConvert) {
    final val = VoiceStateUpdateSelfRequest._(
      channelId: $checkedConvert(
        'channel_id',
        (v) => v as SnowflakeType? ?? '',
      ),
      suppress: $checkedConvert('suppress', (v) => v as bool?),
      requestToSpeakTimestampValue: $checkedConvert(
        'request_to_speak_timestamp',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      silent: $checkedConvert('silent', (v) => v as bool?),
    );
    return val;
  },
  fieldKeyMap: const {
    'channelId': 'channel_id',
    'requestToSpeakTimestampValue': 'request_to_speak_timestamp',
  },
);

Map<String, dynamic> _$VoiceStateUpdateSelfRequestToJson(
  VoiceStateUpdateSelfRequest instance,
) => <String, dynamic>{
  'channel_id': instance.channelId,
  'suppress': ?instance.suppress,
  'silent': ?instance.silent,
  'request_to_speak_timestamp': ?instance.requestToSpeakTimestampValue
      ?.toIso8601String(),
};
