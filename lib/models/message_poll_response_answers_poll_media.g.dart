// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_poll_response_answers_poll_media.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessagePollResponseAnswersPollMedia
_$MessagePollResponseAnswersPollMediaFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MessagePollResponseAnswersPollMedia', json, (
      $checkedConvert,
    ) {
      final val = MessagePollResponseAnswersPollMedia(
        text: $checkedConvert('text', (v) => v as String? ?? ''),
        emoji: $checkedConvert(
          'emoji',
          (v) => v == null
              ? null
              : MessagePollResponseAnswersPollMediaEmoji.fromJson(
                  v as Map<String, dynamic>,
                ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MessagePollResponseAnswersPollMediaToJson(
  MessagePollResponseAnswersPollMedia instance,
) => <String, dynamic>{'text': instance.text, 'emoji': ?instance.emoji};
