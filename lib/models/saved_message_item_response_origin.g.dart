// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_message_item_response_origin.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SavedMessageItemResponseOrigin _$SavedMessageItemResponseOriginFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SavedMessageItemResponseOrigin', json, ($checkedConvert) {
  final val = SavedMessageItemResponseOrigin(
    kind: $checkedConvert(
      'kind',
      (v) => v == null
          ? SavedMessageItemResponseOriginKindKind.$unknown
          : SavedMessageItemResponseOriginKindKind.fromJson(v as String),
    ),
    guild: $checkedConvert(
      'guild',
      (v) => v == null
          ? null
          : SavedMessageItemResponseOriginGuild.fromJson(
              v as Map<String, dynamic>,
            ),
    ),
    channel: $checkedConvert(
      'channel',
      (v) => v == null
          ? _$missingSavedMessageItemResponseOriginChannel()
          : SavedMessageItemResponseOriginChannel.fromJson(
              v as Map<String, dynamic>,
            ),
    ),
    threadParent: $checkedConvert(
      'thread_parent',
      (v) => v == null
          ? null
          : SavedMessageItemResponseOriginThreadParent.fromJson(
              v as Map<String, dynamic>,
            ),
    ),
    recipients: $checkedConvert(
      'recipients',
      (v) => (v as List<dynamic>?)
          ?.map(
            (e) => SavedMessageItemResponseOriginRecipients.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
    ),
  );
  return val;
}, fieldKeyMap: const {'threadParent': 'thread_parent'});

Map<String, dynamic> _$SavedMessageItemResponseOriginToJson(
  SavedMessageItemResponseOrigin instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'guild': instance.guild,
  'channel': instance.channel,
  'thread_parent': instance.threadParent,
  'recipients': instance.recipients,
};
