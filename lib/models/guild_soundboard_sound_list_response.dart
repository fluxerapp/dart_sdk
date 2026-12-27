// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'soundboard_sound_response.dart';

part 'guild_soundboard_sound_list_response.g.dart';

@JsonSerializable()
class GuildSoundboardSoundListResponse {
  const GuildSoundboardSoundListResponse({required this.items});

  factory GuildSoundboardSoundListResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GuildSoundboardSoundListResponseFromJson(json);

  /// The soundboard sounds in the guild
  @JsonKey(defaultValue: <SoundboardSoundResponse>[])
  final List<SoundboardSoundResponse> items;

  Map<String, Object?> toJson() =>
      _$GuildSoundboardSoundListResponseToJson(this);
}
