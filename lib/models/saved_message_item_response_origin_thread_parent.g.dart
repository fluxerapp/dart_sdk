// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_message_item_response_origin_thread_parent.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SavedMessageItemResponseOriginThreadParent
_$SavedMessageItemResponseOriginThreadParentFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SavedMessageItemResponseOriginThreadParent', json, (
  $checkedConvert,
) {
  final val = SavedMessageItemResponseOriginThreadParent(
    id: $checkedConvert('id', (v) => v as SnowflakeStringType? ?? ''),
    name: $checkedConvert('name', (v) => v as String?),
    type: $checkedConvert('type', (v) => (v as num?)?.toInt() ?? 0),
  );
  return val;
});

Map<String, dynamic> _$SavedMessageItemResponseOriginThreadParentToJson(
  SavedMessageItemResponseOriginThreadParent instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'type': instance.type,
};
