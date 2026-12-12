// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_poll_response_results.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessagePollResponseResults _$MessagePollResponseResultsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'MessagePollResponseResults',
  json,
  ($checkedConvert) {
    final val = MessagePollResponseResults(
      isFinalized: $checkedConvert('is_finalized', (v) => v as bool? ?? false),
      totalVotes: $checkedConvert(
        'total_votes',
        (v) => (v as num?)?.toInt() ?? 0,
      ),
      answerCounts: $checkedConvert(
        'answer_counts',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) => MessagePollResponseResultsAnswerCounts.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList(),
      ),
      meAnswerIds: $checkedConvert(
        'me_answer_ids',
        (v) => (v as List<dynamic>?)?.map((e) => (e as num).toInt()).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'isFinalized': 'is_finalized',
    'totalVotes': 'total_votes',
    'answerCounts': 'answer_counts',
    'meAnswerIds': 'me_answer_ids',
  },
);

Map<String, dynamic> _$MessagePollResponseResultsToJson(
  MessagePollResponseResults instance,
) => <String, dynamic>{
  'is_finalized': instance.isFinalized,
  'total_votes': instance.totalVotes,
  'answer_counts': ?instance.answerCounts,
  'me_answer_ids': ?instance.meAnswerIds,
};
