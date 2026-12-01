// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stage_instance_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StageInstanceResponse _$StageInstanceResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'StageInstanceResponse',
  json,
  ($checkedConvert) {
    final val = StageInstanceResponse(
      id: $checkedConvert('id', (v) => v as SnowflakeStringType? ?? ''),
      guildId: $checkedConvert(
        'guild_id',
        (v) => v as SnowflakeStringType? ?? '',
      ),
      channelId: $checkedConvert(
        'channel_id',
        (v) => v as SnowflakeStringType? ?? '',
      ),
      topic: $checkedConvert('topic', (v) => v as String? ?? ''),
      privacyLevel: $checkedConvert(
        'privacy_level',
        (v) => v == null
            ? StageInstancePrivacyLevelSchema.$unknown
            : StageInstancePrivacyLevelSchema.fromJson((v as num).toInt()),
      ),
      discoverableDisabled: $checkedConvert(
        'discoverable_disabled',
        (v) => v as bool? ?? false,
      ),
      guildScheduledEventId: $checkedConvert(
        'guild_scheduled_event_id',
        (v) => v as SnowflakeStringType?,
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'guildId': 'guild_id',
    'channelId': 'channel_id',
    'privacyLevel': 'privacy_level',
    'discoverableDisabled': 'discoverable_disabled',
    'guildScheduledEventId': 'guild_scheduled_event_id',
  },
);

Map<String, dynamic> _$StageInstanceResponseToJson(
  StageInstanceResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'guild_id': instance.guildId,
  'channel_id': instance.channelId,
  'topic': instance.topic,
  'privacy_level': instance.privacyLevel,
  'discoverable_disabled': instance.discoverableDisabled,
  'guild_scheduled_event_id': instance.guildScheduledEventId,
};
