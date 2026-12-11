// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_message_item_response_origin_recipients.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SavedMessageItemResponseOriginRecipients
_$SavedMessageItemResponseOriginRecipientsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SavedMessageItemResponseOriginRecipients', json, (
      $checkedConvert,
    ) {
      final val = SavedMessageItemResponseOriginRecipients(
        id: $checkedConvert('id', (v) => v as SnowflakeStringType? ?? ''),
        username: $checkedConvert('username', (v) => v as String? ?? ''),
        globalName: $checkedConvert('global_name', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'globalName': 'global_name'});

Map<String, dynamic> _$SavedMessageItemResponseOriginRecipientsToJson(
  SavedMessageItemResponseOriginRecipients instance,
) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'global_name': instance.globalName,
};
