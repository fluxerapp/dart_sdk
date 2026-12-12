// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'int32_type.dart';
import 'poll_create_request_answers.dart';
import 'poll_create_request_layout_type_layout_type.dart';
import 'poll_create_request_question.dart';
import 'poll_results_visibility_input.dart';

part 'poll_create_request.g.dart';

@JsonSerializable()
class PollCreateRequest {
  const PollCreateRequest({
    required this.question,
    required this.answers,
    this.resultsVisibility,
    this.duration = 24,
    this.allowMultiselect = false,
    this.anonymousVoting = false,
    this.layoutType = PollCreateRequestLayoutTypeLayoutType.valueDefault,
  });

  factory PollCreateRequest.fromJson(Map<String, Object?> json) =>
      _$PollCreateRequestFromJson(json);

  /// The question of the poll
  @JsonKey(defaultValue: _$missingPollCreateRequestQuestion)
  final PollCreateRequestQuestion question;

  /// The answers to choose from
  @JsonKey(defaultValue: <PollCreateRequestAnswers>[])
  final List<PollCreateRequestAnswers> answers;

  /// How many hours the poll stays open, from 1 to 768 with 24 by default
  final Int32Type duration;

  /// Whether a voter can pick more than one answer
  @JsonKey(name: 'allow_multiselect')
  final bool allowMultiselect;

  /// Whether the votes are anonymous on this poll. Members never see who voted, the author of the poll included. If the channel has moderators_see_anonymous_votes on when the poll is posted, members with SEE_VOTES_ON_ANONYMOUS_POLLS can see who voted. Otherwise members and moderators cannot see who voted, and when the poll ends the records of who voted for what are deleted and only the counts stay
  @JsonKey(name: 'anonymous_voting')
  final bool anonymousVoting;

  /// When the vote counts are shown. Defaults to AFTER_END on an anonymous poll and ALWAYS otherwise
  @JsonKey(includeIfNull: false, name: 'results_visibility')
  final PollResultsVisibilityInput? resultsVisibility;

  /// The layout of the poll
  @JsonKey(name: 'layout_type')
  final PollCreateRequestLayoutTypeLayoutType layoutType;

  Map<String, Object?> toJson() => _$PollCreateRequestToJson(this);
}

PollCreateRequestQuestion _$missingPollCreateRequestQuestion() =>
    PollCreateRequestQuestion.fromJson(const <String, dynamic>{});
