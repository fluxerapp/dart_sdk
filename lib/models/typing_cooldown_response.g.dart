// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'typing_cooldown_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TypingCooldownResponse _$TypingCooldownResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'TypingCooldownResponse',
  json,
  ($checkedConvert) {
    final val = TypingCooldownResponse(
      messageSendCooldownMs: $checkedConvert(
        'message_send_cooldown_ms',
        (v) => (v as num?)?.toInt(),
      ),
      threadCreateCooldownMs: $checkedConvert(
        'thread_create_cooldown_ms',
        (v) => (v as num?)?.toInt(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'messageSendCooldownMs': 'message_send_cooldown_ms',
    'threadCreateCooldownMs': 'thread_create_cooldown_ms',
  },
);

Map<String, dynamic> _$TypingCooldownResponseToJson(
  TypingCooldownResponse instance,
) => <String, dynamic>{
  'message_send_cooldown_ms': ?instance.messageSendCooldownMs,
  'thread_create_cooldown_ms': ?instance.threadCreateCooldownMs,
};
