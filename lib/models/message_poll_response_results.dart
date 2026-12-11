// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'message_poll_response_results_answer_counts.dart';

part 'message_poll_response_results.g.dart';

@JsonSerializable()
class MessagePollResponseResults {
  const MessagePollResponseResults({
    required this.isFinalized,
    required this.answerCounts,
  });

  factory MessagePollResponseResults.fromJson(Map<String, Object?> json) =>
      _$MessagePollResponseResultsFromJson(json);

  /// Whether the counts are final because the poll has ended
  @JsonKey(name: 'is_finalized', defaultValue: false)
  final bool isFinalized;

  /// The counts of the answers that have votes. Answers without votes are left out
  @JsonKey(
    name: 'answer_counts',
    defaultValue: <MessagePollResponseResultsAnswerCounts>[],
  )
  final List<MessagePollResponseResultsAnswerCounts> answerCounts;

  Map<String, Object?> toJson() => _$MessagePollResponseResultsToJson(this);
}
