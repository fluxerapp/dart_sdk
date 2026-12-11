// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'poll_create_request_answers_poll_media_emoji.dart';

part 'poll_create_request_answers_poll_media.g.dart';

@JsonSerializable()
class PollCreateRequestAnswersPollMedia {
  const PollCreateRequestAnswersPollMedia({required this.text, this.emoji});

  factory PollCreateRequestAnswersPollMedia.fromJson(
    Map<String, Object?> json,
  ) => _$PollCreateRequestAnswersPollMediaFromJson(json);

  /// The answer text
  @JsonKey(defaultValue: '')
  final String text;

  /// An emoji shown next to the answer
  @JsonKey(includeIfNull: false)
  final PollCreateRequestAnswersPollMediaEmoji? emoji;

  Map<String, Object?> toJson() =>
      _$PollCreateRequestAnswersPollMediaToJson(this);
}
