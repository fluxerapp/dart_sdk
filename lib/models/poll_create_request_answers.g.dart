// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poll_create_request_answers.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PollCreateRequestAnswers _$PollCreateRequestAnswersFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PollCreateRequestAnswers', json, ($checkedConvert) {
  final val = PollCreateRequestAnswers(
    pollMedia: $checkedConvert(
      'poll_media',
      (v) => v == null
          ? _$missingPollCreateRequestAnswersPollMedia()
          : PollCreateRequestAnswersPollMedia.fromJson(
              v as Map<String, dynamic>,
            ),
    ),
    answerId: $checkedConvert('answer_id', (v) => v),
  );
  return val;
}, fieldKeyMap: const {'pollMedia': 'poll_media', 'answerId': 'answer_id'});

Map<String, dynamic> _$PollCreateRequestAnswersToJson(
  PollCreateRequestAnswers instance,
) => <String, dynamic>{
  'answer_id': ?instance.answerId,
  'poll_media': instance.pollMedia,
};
