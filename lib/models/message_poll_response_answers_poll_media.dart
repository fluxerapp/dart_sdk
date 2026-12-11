// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'message_poll_response_answers_poll_media_emoji.dart';

part 'message_poll_response_answers_poll_media.g.dart';

@JsonSerializable()
class MessagePollResponseAnswersPollMedia {
  const MessagePollResponseAnswersPollMedia({required this.text, this.emoji});

  factory MessagePollResponseAnswersPollMedia.fromJson(
    Map<String, Object?> json,
  ) => _$MessagePollResponseAnswersPollMediaFromJson(json);

  /// The text
  @JsonKey(defaultValue: '')
  final String text;

  /// The emoji shown next to the text
  @JsonKey(includeIfNull: false)
  final MessagePollResponseAnswersPollMediaEmoji? emoji;

  Map<String, Object?> toJson() =>
      _$MessagePollResponseAnswersPollMediaToJson(this);
}
