// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'soundboard_sound_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SoundboardSoundResponse _$SoundboardSoundResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'SoundboardSoundResponse',
  json,
  ($checkedConvert) {
    final val = SoundboardSoundResponse(
      soundId: $checkedConvert(
        'sound_id',
        (v) => v as SnowflakeStringType? ?? '',
      ),
      name: $checkedConvert('name', (v) => v as String? ?? ''),
      volume: $checkedConvert('volume', (v) => v as num? ?? 0),
      emojiId: $checkedConvert('emoji_id', (v) => v as SnowflakeStringType?),
      emojiName: $checkedConvert('emoji_name', (v) => v as String?),
      available: $checkedConvert('available', (v) => v as bool? ?? false),
      guildId: $checkedConvert('guild_id', (v) => v as SnowflakeStringType?),
      user: $checkedConvert(
        'user',
        (v) => v == null
            ? null
            : UserPartialResponse.fromJson(v as Map<String, dynamic>),
      ),
      userId: $checkedConvert('user_id', (v) => v as SnowflakeStringType?),
    );
    return val;
  },
  fieldKeyMap: const {
    'soundId': 'sound_id',
    'emojiId': 'emoji_id',
    'emojiName': 'emoji_name',
    'guildId': 'guild_id',
    'userId': 'user_id',
  },
);

Map<String, dynamic> _$SoundboardSoundResponseToJson(
  SoundboardSoundResponse instance,
) => <String, dynamic>{
  'sound_id': instance.soundId,
  'name': instance.name,
  'volume': instance.volume,
  'emoji_id': instance.emojiId,
  'emoji_name': instance.emojiName,
  'guild_id': ?instance.guildId,
  'available': instance.available,
  'user': ?instance.user,
  'user_id': ?instance.userId,
};
