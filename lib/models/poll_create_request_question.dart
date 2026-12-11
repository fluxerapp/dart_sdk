// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'poll_create_request_question.g.dart';

@JsonSerializable()
class PollCreateRequestQuestion {
  const PollCreateRequestQuestion({required this.text, this.emoji});

  factory PollCreateRequestQuestion.fromJson(Map<String, Object?> json) =>
      _$PollCreateRequestQuestionFromJson(json);

  /// The question
  @JsonKey(defaultValue: '')
  final String text;

  /// Not supported. A question takes text only
  @JsonKey(includeIfNull: false)
  final dynamic emoji;

  Map<String, Object?> toJson() => _$PollCreateRequestQuestionToJson(this);
}
