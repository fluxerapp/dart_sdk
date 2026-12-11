// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_message_item_response_source.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SavedMessageItemResponseSource _$SavedMessageItemResponseSourceFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'SavedMessageItemResponseSource',
  json,
  ($checkedConvert) {
    final val = SavedMessageItemResponseSource(
      type: $checkedConvert('type', (v) => v as String? ?? ''),
      guildId: $checkedConvert('guild_id', (v) => v as SnowflakeStringType?),
      channelId: $checkedConvert(
        'channel_id',
        (v) => v as SnowflakeStringType? ?? '',
      ),
      messageId: $checkedConvert(
        'message_id',
        (v) => v as SnowflakeStringType? ?? '',
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'guildId': 'guild_id',
    'channelId': 'channel_id',
    'messageId': 'message_id',
  },
);

Map<String, dynamic> _$SavedMessageItemResponseSourceToJson(
  SavedMessageItemResponseSource instance,
) => <String, dynamic>{
  'type': instance.type,
  'guild_id': instance.guildId,
  'channel_id': instance.channelId,
  'message_id': instance.messageId,
};
