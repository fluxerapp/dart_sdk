// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poll_create_request_answers_poll_media_emoji.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PollCreateRequestAnswersPollMediaEmoji
_$PollCreateRequestAnswersPollMediaEmojiFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PollCreateRequestAnswersPollMediaEmoji', json, (
      $checkedConvert,
    ) {
      final val = PollCreateRequestAnswersPollMediaEmoji(
        id: $checkedConvert('id', (v) => v as SnowflakeType?),
        name: $checkedConvert('name', (v) => v as String?),
        animated: $checkedConvert('animated', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$PollCreateRequestAnswersPollMediaEmojiToJson(
  PollCreateRequestAnswersPollMediaEmoji instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'name': ?instance.name,
  'animated': ?instance.animated,
};
