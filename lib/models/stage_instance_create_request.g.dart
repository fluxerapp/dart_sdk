// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stage_instance_create_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StageInstanceCreateRequest _$StageInstanceCreateRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'StageInstanceCreateRequest',
  json,
  ($checkedConvert) {
    final val = StageInstanceCreateRequest._(
      channelId: $checkedConvert(
        'channel_id',
        (v) => v as SnowflakeType? ?? '',
      ),
      topic: $checkedConvert('topic', (v) => v as String? ?? ''),
      privacyLevel: $checkedConvert(
        'privacy_level',
        (v) => v == null
            ? null
            : StageInstancePrivacyLevelSchemaInput.fromJson((v as num).toInt()),
      ),
      sendStartNotification: $checkedConvert(
        'send_start_notification',
        (v) => v as bool?,
      ),
      guildScheduledEventIdValue: $checkedConvert(
        'guild_scheduled_event_id',
        (v) => v as SnowflakeType?,
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'channelId': 'channel_id',
    'privacyLevel': 'privacy_level',
    'sendStartNotification': 'send_start_notification',
    'guildScheduledEventIdValue': 'guild_scheduled_event_id',
  },
);

Map<String, dynamic> _$StageInstanceCreateRequestToJson(
  StageInstanceCreateRequest instance,
) => <String, dynamic>{
  'channel_id': instance.channelId,
  'topic': instance.topic,
  'privacy_level': ?instance.privacyLevel,
  'send_start_notification': ?instance.sendStartNotification,
  'guild_scheduled_event_id': ?instance.guildScheduledEventIdValue,
};
