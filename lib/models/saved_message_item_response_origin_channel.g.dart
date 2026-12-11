// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_message_item_response_origin_channel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SavedMessageItemResponseOriginChannel
_$SavedMessageItemResponseOriginChannelFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SavedMessageItemResponseOriginChannel', json, (
      $checkedConvert,
    ) {
      final val = SavedMessageItemResponseOriginChannel(
        id: $checkedConvert('id', (v) => v as SnowflakeStringType? ?? ''),
        name: $checkedConvert('name', (v) => v as String?),
        type: $checkedConvert('type', (v) => (v as num?)?.toInt() ?? 0),
      );
      return val;
    });

Map<String, dynamic> _$SavedMessageItemResponseOriginChannelToJson(
  SavedMessageItemResponseOriginChannel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'type': instance.type,
};
