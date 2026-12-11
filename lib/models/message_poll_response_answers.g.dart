// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_poll_response_answers.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessagePollResponseAnswers _$MessagePollResponseAnswersFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MessagePollResponseAnswers', json, ($checkedConvert) {
  final val = MessagePollResponseAnswers(
    answerId: $checkedConvert('answer_id', (v) => (v as num?)?.toInt() ?? 0),
    pollMedia: $checkedConvert(
      'poll_media',
      (v) => v == null
          ? _$missingMessagePollResponseAnswersPollMedia()
          : MessagePollResponseAnswersPollMedia.fromJson(
              v as Map<String, dynamic>,
            ),
    ),
  );
  return val;
}, fieldKeyMap: const {'answerId': 'answer_id', 'pollMedia': 'poll_media'});

Map<String, dynamic> _$MessagePollResponseAnswersToJson(
  MessagePollResponseAnswers instance,
) => <String, dynamic>{
  'answer_id': instance.answerId,
  'poll_media': instance.pollMedia,
};
