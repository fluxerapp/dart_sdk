// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'int32_type.dart';
import 'message_poll_response_answers_poll_media.dart';

part 'message_poll_response_answers.g.dart';

@JsonSerializable()
class MessagePollResponseAnswers {
  const MessagePollResponseAnswers({
    required this.answerId,
    required this.pollMedia,
  });

  factory MessagePollResponseAnswers.fromJson(Map<String, Object?> json) =>
      _$MessagePollResponseAnswersFromJson(json);

  /// The ID of the answer, from 1 in order
  @JsonKey(name: 'answer_id', defaultValue: 0)
  final Int32Type answerId;

  /// The text and emoji of the answer
  @JsonKey(
    name: 'poll_media',
    defaultValue: _$missingMessagePollResponseAnswersPollMedia,
  )
  final MessagePollResponseAnswersPollMedia pollMedia;

  Map<String, Object?> toJson() => _$MessagePollResponseAnswersToJson(this);
}

MessagePollResponseAnswersPollMedia
_$missingMessagePollResponseAnswersPollMedia() =>
    MessagePollResponseAnswersPollMedia.fromJson(const <String, dynamic>{});
