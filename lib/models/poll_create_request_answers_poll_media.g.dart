// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poll_create_request_answers_poll_media.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PollCreateRequestAnswersPollMedia _$PollCreateRequestAnswersPollMediaFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PollCreateRequestAnswersPollMedia', json, (
  $checkedConvert,
) {
  final val = PollCreateRequestAnswersPollMedia(
    text: $checkedConvert('text', (v) => v as String? ?? ''),
    emoji: $checkedConvert(
      'emoji',
      (v) => v == null
          ? null
          : PollCreateRequestAnswersPollMediaEmoji.fromJson(
              v as Map<String, dynamic>,
            ),
    ),
  );
  return val;
});

Map<String, dynamic> _$PollCreateRequestAnswersPollMediaToJson(
  PollCreateRequestAnswersPollMedia instance,
) => <String, dynamic>{'text': instance.text, 'emoji': ?instance.emoji};
