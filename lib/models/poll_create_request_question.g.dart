// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poll_create_request_question.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PollCreateRequestQuestion _$PollCreateRequestQuestionFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PollCreateRequestQuestion', json, ($checkedConvert) {
  final val = PollCreateRequestQuestion(
    text: $checkedConvert('text', (v) => v as String? ?? ''),
    emoji: $checkedConvert('emoji', (v) => v),
  );
  return val;
});

Map<String, dynamic> _$PollCreateRequestQuestionToJson(
  PollCreateRequestQuestion instance,
) => <String, dynamic>{'text': instance.text, 'emoji': ?instance.emoji};
