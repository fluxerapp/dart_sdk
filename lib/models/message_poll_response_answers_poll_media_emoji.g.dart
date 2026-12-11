// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_poll_response_answers_poll_media_emoji.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessagePollResponseAnswersPollMediaEmoji
_$MessagePollResponseAnswersPollMediaEmojiFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MessagePollResponseAnswersPollMediaEmoji', json, (
      $checkedConvert,
    ) {
      final val = MessagePollResponseAnswersPollMediaEmoji(
        id: $checkedConvert('id', (v) => v as SnowflakeStringType?),
        name: $checkedConvert('name', (v) => v as String? ?? ''),
        animated: $checkedConvert('animated', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$MessagePollResponseAnswersPollMediaEmojiToJson(
  MessagePollResponseAnswersPollMediaEmoji instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'animated': ?instance.animated,
};
