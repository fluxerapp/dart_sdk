// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'poll_create_request_answers_poll_media.dart';

part 'poll_create_request_answers.g.dart';

@JsonSerializable()
class PollCreateRequestAnswers {
  const PollCreateRequestAnswers({required this.pollMedia, this.answerId});

  factory PollCreateRequestAnswers.fromJson(Map<String, Object?> json) =>
      _$PollCreateRequestAnswersFromJson(json);

  /// Ignored. The server assigns answer IDs from 1 in order
  @JsonKey(includeIfNull: false, name: 'answer_id')
  final dynamic answerId;
  @JsonKey(
    name: 'poll_media',
    defaultValue: _$missingPollCreateRequestAnswersPollMedia,
  )
  final PollCreateRequestAnswersPollMedia pollMedia;

  Map<String, Object?> toJson() => _$PollCreateRequestAnswersToJson(this);
}

PollCreateRequestAnswersPollMedia
_$missingPollCreateRequestAnswersPollMedia() =>
    PollCreateRequestAnswersPollMedia.fromJson(const <String, dynamic>{});
