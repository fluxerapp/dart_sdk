// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_poll_response_results_answer_counts.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessagePollResponseResultsAnswerCounts
_$MessagePollResponseResultsAnswerCountsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MessagePollResponseResultsAnswerCounts', json, (
      $checkedConvert,
    ) {
      final val = MessagePollResponseResultsAnswerCounts(
        id: $checkedConvert('id', (v) => (v as num?)?.toInt() ?? 0),
        count: $checkedConvert('count', (v) => (v as num?)?.toInt() ?? 0),
        meVoted: $checkedConvert('me_voted', (v) => v as bool?),
      );
      return val;
    }, fieldKeyMap: const {'meVoted': 'me_voted'});

Map<String, dynamic> _$MessagePollResponseResultsAnswerCountsToJson(
  MessagePollResponseResultsAnswerCounts instance,
) => <String, dynamic>{
  'id': instance.id,
  'count': instance.count,
  'me_voted': ?instance.meVoted,
};
