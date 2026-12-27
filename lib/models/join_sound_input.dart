// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_string_type.dart';

part 'join_sound_input.g.dart';

@JsonSerializable()
class JoinSoundInput {
  const JoinSoundInput({required this.soundId, required this.guildId});

  factory JoinSoundInput.fromJson(Map<String, Object?> json) =>
      _$JoinSoundInputFromJson(json);

  /// The ID of the soundboard sound played when joining a voice channel
  @JsonKey(name: 'sound_id', defaultValue: '')
  final SnowflakeStringType soundId;

  /// The ID of the source guild of the sound, 0 for default and legacy sounds
  @JsonKey(name: 'guild_id', defaultValue: '')
  final SnowflakeStringType guildId;

  Map<String, Object?> toJson() => _$JoinSoundInputToJson(this);
}
