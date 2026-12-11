// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_message_item_response_message_message_reference.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SavedMessageItemResponseMessageMessageReference
_$SavedMessageItemResponseMessageMessageReferenceFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'SavedMessageItemResponseMessageMessageReference',
  json,
  ($checkedConvert) {
    final val = SavedMessageItemResponseMessageMessageReference(
      channelId: $checkedConvert(
        'channel_id',
        (v) => v as SnowflakeStringType? ?? '',
      ),
      type: $checkedConvert(
        'type',
        (v) => v == null
            ? MessageReferenceType.$unknown
            : MessageReferenceType.fromJson((v as num).toInt()),
      ),
      messageId: $checkedConvert(
        'message_id',
        (v) => v as SnowflakeStringType?,
      ),
      guildId: $checkedConvert('guild_id', (v) => v as SnowflakeStringType?),
    );
    return val;
  },
  fieldKeyMap: const {
    'channelId': 'channel_id',
    'messageId': 'message_id',
    'guildId': 'guild_id',
  },
);

Map<String, dynamic> _$SavedMessageItemResponseMessageMessageReferenceToJson(
  SavedMessageItemResponseMessageMessageReference instance,
) => <String, dynamic>{
  'channel_id': instance.channelId,
  'message_id': ?instance.messageId,
  'guild_id': ?instance.guildId,
  'type': instance.type,
};
