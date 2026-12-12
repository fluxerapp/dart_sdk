// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'int32_type.dart';
import 'message_poll_response_answers.dart';
import 'message_poll_response_question.dart';
import 'message_poll_response_results.dart';
import 'poll_results_visibility.dart';

part 'message_poll_response.g.dart';

@JsonSerializable()
class MessagePollResponse {
  const MessagePollResponse({
    required this.question,
    required this.answers,
    required this.expiry,
    required this.allowMultiselect,
    required this.anonymousVoting,
    required this.moderatorsSeeVotes,
    required this.resultsVisibility,
    required this.layoutType,
    this.results,
  });

  factory MessagePollResponse.fromJson(Map<String, Object?> json) =>
      _$MessagePollResponseFromJson(json);

  /// The question of the poll
  @JsonKey(defaultValue: _$missingMessagePollResponseQuestion)
  final MessagePollResponseQuestion question;

  /// The answers to choose from
  @JsonKey(defaultValue: <MessagePollResponseAnswers>[])
  final List<MessagePollResponseAnswers> answers;

  /// When the poll ends
  @JsonKey(defaultValue: _$missingDateTime)
  final DateTime expiry;

  /// Whether a voter can pick more than one answer
  @JsonKey(name: 'allow_multiselect', defaultValue: false)
  final bool allowMultiselect;

  /// Whether the votes are anonymous on this poll
  @JsonKey(name: 'anonymous_voting', defaultValue: false)
  final bool anonymousVoting;

  /// Whether members with SEE_VOTES_ON_ANONYMOUS_POLLS can see who voted on this anonymous poll. Copied from the channel when the poll is posted
  @JsonKey(name: 'moderators_see_votes', defaultValue: false)
  final bool moderatorsSeeVotes;

  /// When the vote counts are shown
  @JsonKey(
    name: 'results_visibility',
    defaultValue: PollResultsVisibility.$unknown,
  )
  final PollResultsVisibility resultsVisibility;

  /// The layout of the poll
  @JsonKey(name: 'layout_type', defaultValue: 0)
  final Int32Type layoutType;

  /// The vote counts of the poll
  @JsonKey(includeIfNull: false)
  final MessagePollResponseResults? results;

  Map<String, Object?> toJson() => _$MessagePollResponseToJson(this);
}

DateTime _$missingDateTime() =>
    DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);

MessagePollResponseQuestion _$missingMessagePollResponseQuestion() =>
    MessagePollResponseQuestion.fromJson(const <String, dynamic>{});
