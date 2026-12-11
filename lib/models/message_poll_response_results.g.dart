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
      answerCounts: $checkedConvert(
        'answer_counts',
        (v) =>
            (v as List<dynamic>?)
                ?.map(
                  (e) => MessagePollResponseResultsAnswerCounts.fromJson(
                    e as Map<String, dynamic>,
                  ),
                )
                .toList() ??
            [],
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'isFinalized': 'is_finalized',
    'answerCounts': 'answer_counts',
  },
);

Map<String, dynamic> _$MessagePollResponseResultsToJson(
  MessagePollResponseResults instance,
) => <String, dynamic>{
  'is_finalized': instance.isFinalized,
  'answer_counts': instance.answerCounts,
};
