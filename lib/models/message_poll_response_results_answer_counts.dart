// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'int32_type.dart';

part 'message_poll_response_results_answer_counts.g.dart';

@JsonSerializable()
class MessagePollResponseResultsAnswerCounts {
  const MessagePollResponseResultsAnswerCounts({
    required this.id,
    required this.count,
    this.meVoted,
  });

  factory MessagePollResponseResultsAnswerCounts.fromJson(
    Map<String, Object?> json,
  ) => _$MessagePollResponseResultsAnswerCountsFromJson(json);

  /// The ID of the answer
  @JsonKey(defaultValue: 0)
  final Int32Type id;

  /// The number of votes for the answer
  @JsonKey(defaultValue: 0)
  final Int32Type count;

  /// Whether the current user voted for the answer. Left out of events sent to everyone
  @JsonKey(includeIfNull: false, name: 'me_voted')
  final bool? meVoted;

  Map<String, Object?> toJson() =>
      _$MessagePollResponseResultsAnswerCountsToJson(this);
}
