// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_string_type.dart';

part 'message_poll_response_answers_poll_media_emoji.g.dart';

@JsonSerializable()
class MessagePollResponseAnswersPollMediaEmoji {
  const MessagePollResponseAnswersPollMediaEmoji({
    required this.id,
    required this.name,
    this.animated,
  });

  factory MessagePollResponseAnswersPollMediaEmoji.fromJson(
    Map<String, Object?> json,
  ) => _$MessagePollResponseAnswersPollMediaEmojiFromJson(json);

  /// The ID of the custom emoji, or null for a Unicode emoji
  @JsonKey(includeIfNull: true)
  final SnowflakeStringType? id;

  /// The Unicode emoji, or the name of the custom emoji
  @JsonKey(defaultValue: '')
  final String name;

  /// Whether the custom emoji is animated
  @JsonKey(includeIfNull: false)
  final bool? animated;

  Map<String, Object?> toJson() =>
      _$MessagePollResponseAnswersPollMediaEmojiToJson(this);
}
