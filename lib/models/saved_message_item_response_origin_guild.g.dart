// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_message_item_response_origin_guild.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SavedMessageItemResponseOriginGuild
_$SavedMessageItemResponseOriginGuildFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SavedMessageItemResponseOriginGuild', json, (
      $checkedConvert,
    ) {
      final val = SavedMessageItemResponseOriginGuild(
        id: $checkedConvert('id', (v) => v as SnowflakeStringType? ?? ''),
        name: $checkedConvert('name', (v) => v as String? ?? ''),
        icon: $checkedConvert('icon', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$SavedMessageItemResponseOriginGuildToJson(
  SavedMessageItemResponseOriginGuild instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'icon': instance.icon,
};
