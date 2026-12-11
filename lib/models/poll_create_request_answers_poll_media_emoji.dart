// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_type.dart';

part 'poll_create_request_answers_poll_media_emoji.g.dart';

@JsonSerializable()
class PollCreateRequestAnswersPollMediaEmoji {
  const PollCreateRequestAnswersPollMediaEmoji({
    this.id,
    this.name,
    this.animated,
  });

  factory PollCreateRequestAnswersPollMediaEmoji.fromJson(
    Map<String, Object?> json,
  ) => _$PollCreateRequestAnswersPollMediaEmojiFromJson(json);

  /// The ID of a custom emoji
  @JsonKey(includeIfNull: false)
  final SnowflakeType? id;

  /// The Unicode emoji, or the name of the custom emoji
  @JsonKey(includeIfNull: false)
  final String? name;

  /// Ignored. The server reads this from the custom emoji
  @JsonKey(includeIfNull: false)
  final bool? animated;

  Map<String, Object?> toJson() =>
      _$PollCreateRequestAnswersPollMediaEmojiToJson(this);
}
