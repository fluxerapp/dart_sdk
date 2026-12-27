// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guild_soundboard_sound_create_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuildSoundboardSoundCreateRequest _$GuildSoundboardSoundCreateRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'GuildSoundboardSoundCreateRequest',
  json,
  ($checkedConvert) {
    final val = GuildSoundboardSoundCreateRequest._(
      name: $checkedConvert('name', (v) => v as String? ?? ''),
      sound: $checkedConvert('sound', (v) => v as Base64ImageType? ?? ''),
      volumeValue: $checkedConvert('volume', (v) => v as num?),
      emojiIdValue: $checkedConvert('emoji_id', (v) => v as SnowflakeType?),
      emojiNameValue: $checkedConvert('emoji_name', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'volumeValue': 'volume',
    'emojiIdValue': 'emoji_id',
    'emojiNameValue': 'emoji_name',
  },
);

Map<String, dynamic> _$GuildSoundboardSoundCreateRequestToJson(
  GuildSoundboardSoundCreateRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'sound': instance.sound,
  'volume': ?instance.volumeValue,
  'emoji_id': ?instance.emojiIdValue,
  'emoji_name': ?instance.emojiNameValue,
};
