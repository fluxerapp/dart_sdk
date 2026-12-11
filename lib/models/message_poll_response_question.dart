// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'message_poll_response_question.g.dart';

@JsonSerializable()
class MessagePollResponseQuestion {
  const MessagePollResponseQuestion({required this.text});

  factory MessagePollResponseQuestion.fromJson(Map<String, Object?> json) =>
      _$MessagePollResponseQuestionFromJson(json);

  /// The question
  @JsonKey(defaultValue: '')
  final String text;

  Map<String, Object?> toJson() => _$MessagePollResponseQuestionToJson(this);
}
