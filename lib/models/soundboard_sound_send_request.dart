// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'json_nullable.dart';

import 'snowflake_type.dart';

part 'soundboard_sound_send_request.g.dart';

@JsonSerializable(constructor: '_')
class SoundboardSoundSendRequest {
  SoundboardSoundSendRequest({
    required this.soundId,
    JsonNullable<SnowflakeType> sourceGuildId =
        const JsonNullable<SnowflakeType>.undefined(),
  }) : sourceGuildId = sourceGuildId,
       sourceGuildIdValue = sourceGuildId.value,
       _sourceGuildIdPresent = sourceGuildId.isPresent;

  const SoundboardSoundSendRequest._({
    required this.soundId,
    this.sourceGuildIdValue,
  }) : sourceGuildId = const JsonNullable<SnowflakeType>.undefined(),
       _sourceGuildIdPresent = false;
  factory SoundboardSoundSendRequest.patch(Map<String, Object?> json) =>
      SoundboardSoundSendRequest.fromJson(json);

  factory SoundboardSoundSendRequest.fromJson(Map<String, Object?> json) {
    final value = _$SoundboardSoundSendRequestFromJson(json);
    return SoundboardSoundSendRequest(
      soundId: value.soundId,
      sourceGuildId: json.containsKey('source_guild_id')
          ? JsonNullable<SnowflakeType>.of(value.sourceGuildIdValue)
          : const JsonNullable<SnowflakeType>.undefined(),
    );
  }

  /// The ID of the soundboard sound to send
  @JsonKey(name: 'sound_id', defaultValue: '')
  final SnowflakeType soundId;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<SnowflakeType> sourceGuildId;
  @JsonKey(includeIfNull: false, name: 'source_guild_id')
  final SnowflakeType? sourceGuildIdValue;
  final bool _sourceGuildIdPresent;

  Map<String, Object?> toJson() {
    final json = _$SoundboardSoundSendRequestToJson(this);
    if (_sourceGuildIdPresent) {
      json.putIfAbsent('source_guild_id', () => sourceGuildIdValue);
    }
    return json;
  }
}
