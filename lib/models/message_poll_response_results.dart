// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'int32_type.dart';
import 'message_poll_response_results_answer_counts.dart';

part 'message_poll_response_results.g.dart';

@JsonSerializable()
class MessagePollResponseResults {
  const MessagePollResponseResults({
    required this.isFinalized,
    required this.totalVotes,
    this.answerCounts,
    this.meAnswerIds,
  });

  factory MessagePollResponseResults.fromJson(Map<String, Object?> json) =>
      _$MessagePollResponseResultsFromJson(json);

  /// Whether the counts are final because the poll has ended
  @JsonKey(name: 'is_finalized', defaultValue: false)
  final bool isFinalized;

  /// The number of votes on all answers together
  @JsonKey(name: 'total_votes', defaultValue: 0)
  final Int32Type totalVotes;

  /// The counts of the answers that have votes. Answers without votes are left out. The whole list is left out while results_visibility hides the counts from you
  @JsonKey(includeIfNull: false, name: 'answer_counts')
  final List<MessagePollResponseResultsAnswerCounts>? answerCounts;

  /// The answers you voted for. Sent only to you, and only while answer_counts is left out
  @JsonKey(includeIfNull: false, name: 'me_answer_ids')
  final List<Int32Type>? meAnswerIds;

  Map<String, Object?> toJson() => _$MessagePollResponseResultsToJson(this);
}
