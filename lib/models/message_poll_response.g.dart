// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_poll_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessagePollResponse _$MessagePollResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'MessagePollResponse',
  json,
  ($checkedConvert) {
    final val = MessagePollResponse(
      question: $checkedConvert(
        'question',
        (v) => v == null
            ? _$missingMessagePollResponseQuestion()
            : MessagePollResponseQuestion.fromJson(v as Map<String, dynamic>),
      ),
      answers: $checkedConvert(
        'answers',
        (v) =>
            (v as List<dynamic>?)
                ?.map(
                  (e) => MessagePollResponseAnswers.fromJson(
                    e as Map<String, dynamic>,
                  ),
                )
                .toList() ??
            [],
      ),
      expiry: $checkedConvert(
        'expiry',
        (v) => v == null ? _$missingDateTime() : DateTime.parse(v as String),
      ),
      allowMultiselect: $checkedConvert(
        'allow_multiselect',
        (v) => v as bool? ?? false,
      ),
      anonymousVoting: $checkedConvert(
        'anonymous_voting',
        (v) => v as bool? ?? false,
      ),
      moderatorsSeeVotes: $checkedConvert(
        'moderators_see_votes',
        (v) => v as bool? ?? false,
      ),
      resultsVisibility: $checkedConvert(
        'results_visibility',
        (v) => v == null
            ? PollResultsVisibility.$unknown
            : PollResultsVisibility.fromJson((v as num).toInt()),
      ),
      layoutType: $checkedConvert(
        'layout_type',
        (v) => (v as num?)?.toInt() ?? 0,
      ),
      results: $checkedConvert(
        'results',
        (v) => v == null
            ? null
            : MessagePollResponseResults.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'allowMultiselect': 'allow_multiselect',
    'anonymousVoting': 'anonymous_voting',
    'moderatorsSeeVotes': 'moderators_see_votes',
    'resultsVisibility': 'results_visibility',
    'layoutType': 'layout_type',
  },
);

Map<String, dynamic> _$MessagePollResponseToJson(
  MessagePollResponse instance,
) => <String, dynamic>{
  'question': instance.question,
  'answers': instance.answers,
  'expiry': instance.expiry.toIso8601String(),
  'allow_multiselect': instance.allowMultiselect,
  'anonymous_voting': instance.anonymousVoting,
  'moderators_see_votes': instance.moderatorsSeeVotes,
  'results_visibility': instance.resultsVisibility,
  'layout_type': instance.layoutType,
  'results': ?instance.results,
};
