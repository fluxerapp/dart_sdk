// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'join_sound_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JoinSoundInput _$JoinSoundInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate('JoinSoundInput', json, ($checkedConvert) {
      final val = JoinSoundInput(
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

Map<String, dynamic> _$JoinSoundInputToJson(JoinSoundInput instance) =>
    <String, dynamic>{
      'sound_id': instance.soundId,
      'guild_id': instance.guildId,
    };
