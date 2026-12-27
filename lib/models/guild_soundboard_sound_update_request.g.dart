// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guild_soundboard_sound_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuildSoundboardSoundUpdateRequest _$GuildSoundboardSoundUpdateRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'GuildSoundboardSoundUpdateRequest',
  json,
  ($checkedConvert) {
    final val = GuildSoundboardSoundUpdateRequest._(
      name: $checkedConvert('name', (v) => v as String?),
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

Map<String, dynamic> _$GuildSoundboardSoundUpdateRequestToJson(
  GuildSoundboardSoundUpdateRequest instance,
) => <String, dynamic>{
  'name': ?instance.name,
  'volume': ?instance.volumeValue,
  'emoji_id': ?instance.emojiIdValue,
  'emoji_name': ?instance.emojiNameValue,
};
