// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'soundboard_sound_send_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SoundboardSoundSendRequest _$SoundboardSoundSendRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'SoundboardSoundSendRequest',
  json,
  ($checkedConvert) {
    final val = SoundboardSoundSendRequest._(
      soundId: $checkedConvert('sound_id', (v) => v as SnowflakeType? ?? ''),
      sourceGuildIdValue: $checkedConvert(
        'source_guild_id',
        (v) => v as SnowflakeType?,
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'soundId': 'sound_id',
    'sourceGuildIdValue': 'source_guild_id',
  },
);

Map<String, dynamic> _$SoundboardSoundSendRequestToJson(
  SoundboardSoundSendRequest instance,
) => <String, dynamic>{
  'sound_id': instance.soundId,
  'source_guild_id': ?instance.sourceGuildIdValue,
};
