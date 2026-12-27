// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'join_sound.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JoinSound _$JoinSoundFromJson(Map<String, dynamic> json) =>
    $checkedCreate('JoinSound', json, ($checkedConvert) {
      final val = JoinSound(
        soundId: $checkedConvert(
          'sound_id',
          (v) => v as SnowflakeStringType? ?? '',
        ),
        guildId: $checkedConvert(
          'guild_id',
          (v) => v as SnowflakeStringType? ?? '',
        ),
      );
      return val;
    }, fieldKeyMap: const {'soundId': 'sound_id', 'guildId': 'guild_id'});

Map<String, dynamic> _$JoinSoundToJson(JoinSound instance) => <String, dynamic>{
  'sound_id': instance.soundId,
  'guild_id': instance.guildId,
};
