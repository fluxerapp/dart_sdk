// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poll_create_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PollCreateRequest _$PollCreateRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PollCreateRequest',
      json,
      ($checkedConvert) {
        final val = PollCreateRequest(
          question: $checkedConvert(
            'question',
            (v) => v == null
                ? _$missingPollCreateRequestQuestion()
                : PollCreateRequestQuestion.fromJson(v as Map<String, dynamic>),
          ),
          answers: $checkedConvert(
            'answers',
            (v) =>
                (v as List<dynamic>?)
                    ?.map(
                      (e) => PollCreateRequestAnswers.fromJson(
                        e as Map<String, dynamic>,
                      ),
                    )
                    .toList() ??
                [],
          ),
          resultsVisibility: $checkedConvert(
            'results_visibility',
            (v) => v == null
                ? null
                : PollResultsVisibilityInput.fromJson((v as num).toInt()),
          ),
          duration: $checkedConvert(
            'duration',
            (v) => (v as num?)?.toInt() ?? 24,
          ),
          allowMultiselect: $checkedConvert(
            'allow_multiselect',
            (v) => v as bool? ?? false,
          ),
          anonymousVoting: $checkedConvert(
            'anonymous_voting',
            (v) => v as bool? ?? false,
          ),
          layoutType: $checkedConvert(
            'layout_type',
            (v) => v == null
                ? PollCreateRequestLayoutTypeLayoutType.valueDefault
                : PollCreateRequestLayoutTypeLayoutType.fromJson(
                    (v as num).toInt(),
                  ),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'resultsVisibility': 'results_visibility',
        'allowMultiselect': 'allow_multiselect',
        'anonymousVoting': 'anonymous_voting',
        'layoutType': 'layout_type',
      },
    );

Map<String, dynamic> _$PollCreateRequestToJson(PollCreateRequest instance) =>
    <String, dynamic>{
      'question': instance.question,
      'answers': instance.answers,
      'duration': instance.duration,
      'allow_multiselect': instance.allowMultiselect,
      'anonymous_voting': instance.anonymousVoting,
      'results_visibility': ?instance.resultsVisibility,
      'layout_type': instance.layoutType,
    };
