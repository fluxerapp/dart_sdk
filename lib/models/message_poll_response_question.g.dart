// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_poll_response_question.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessagePollResponseQuestion _$MessagePollResponseQuestionFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MessagePollResponseQuestion', json, ($checkedConvert) {
  final val = MessagePollResponseQuestion(
    text: $checkedConvert('text', (v) => v as String? ?? ''),
  );
  return val;
});

Map<String, dynamic> _$MessagePollResponseQuestionToJson(
  MessagePollResponseQuestion instance,
) => <String, dynamic>{'text': instance.text};
