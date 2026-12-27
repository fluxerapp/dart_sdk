// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_string_type.dart';
import 'user_partial_response.dart';

part 'soundboard_sound_response.g.dart';

@JsonSerializable()
class SoundboardSoundResponse {
  const SoundboardSoundResponse({
    required this.soundId,
    required this.name,
    required this.volume,
    required this.emojiId,
    required this.emojiName,
    required this.available,
    this.guildId,
    this.user,
    this.userId,
  });

  factory SoundboardSoundResponse.fromJson(Map<String, Object?> json) =>
      _$SoundboardSoundResponseFromJson(json);

  /// The ID of the soundboard sound
  @JsonKey(name: 'sound_id', defaultValue: '')
  final SnowflakeStringType soundId;

  /// The name of the soundboard sound (2-32 characters)
  @JsonKey(defaultValue: '')
  final String name;

  /// The volume of the soundboard sound, from 0 to 1
  @JsonKey(defaultValue: 0)
  final num volume;

  /// The ID of the sound's custom emoji
  @JsonKey(includeIfNull: true, name: 'emoji_id')
  final SnowflakeStringType? emojiId;

  /// The unicode character of the sound's emoji
  @JsonKey(includeIfNull: true, name: 'emoji_name')
  final String? emojiName;

  /// The ID of the source guild
  @JsonKey(includeIfNull: false, name: 'guild_id')
  final SnowflakeStringType? guildId;

  /// Whether this guild sound can be used
  @JsonKey(defaultValue: false)
  final bool available;

  /// The user who created this sound, for expression managers and create or update contexts
  @JsonKey(includeIfNull: false)
  final UserPartialResponse? user;

  /// The ID of the user who created this sound, in soundboard gateway events
  @JsonKey(includeIfNull: false, name: 'user_id')
  final SnowflakeStringType? userId;

  Map<String, Object?> toJson() => _$SoundboardSoundResponseToJson(this);
}
