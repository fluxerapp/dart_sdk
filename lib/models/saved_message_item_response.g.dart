// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_message_item_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SavedMessageItemResponse _$SavedMessageItemResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'SavedMessageItemResponse',
  json,
  ($checkedConvert) {
    final val = SavedMessageItemResponse(
      id: $checkedConvert('id', (v) => v as SnowflakeStringType? ?? ''),
      kind: $checkedConvert('kind', (v) => v as String? ?? ''),
      name: $checkedConvert('name', (v) => v as String?),
      tags: $checkedConvert(
        'tags',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      ),
      savedAt: $checkedConvert(
        'saved_at',
        (v) => v == null ? _$missingDateTime() : DateTime.parse(v as String),
      ),
      snapshotAt: $checkedConvert(
        'snapshot_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      snapshot: $checkedConvert(
        'snapshot',
        (v) => v == null
            ? SavedMessageItemResponseSnapshotSnapshot.$unknown
            : SavedMessageItemResponseSnapshotSnapshot.fromJson(v as String),
      ),
      snapshotSource: $checkedConvert(
        'snapshot_source',
        (v) => v == null
            ? null
            : SavedMessageItemResponseSnapshotSourceSnapshotSource.fromJson(
                v as String,
              ),
      ),
      source: $checkedConvert(
        'source',
        (v) => v == null
            ? _$missingSavedMessageItemResponseSource()
            : SavedMessageItemResponseSource.fromJson(
                v as Map<String, dynamic>,
              ),
      ),
      available: $checkedConvert('available', (v) => v as bool? ?? false),
      message: $checkedConvert(
        'message',
        (v) => v == null
            ? null
            : SavedMessageItemResponseMessage.fromJson(
                v as Map<String, dynamic>,
              ),
      ),
      origin: $checkedConvert(
        'origin',
        (v) => v == null
            ? _$missingSavedMessageItemResponseOrigin()
            : SavedMessageItemResponseOrigin.fromJson(
                v as Map<String, dynamic>,
              ),
      ),
      editedSinceSaved: $checkedConvert(
        'edited_since_saved',
        (v) => v as bool?,
      ),
      contentHidden: $checkedConvert('content_hidden', (v) => v as bool?),
    );
    return val;
  },
  fieldKeyMap: const {
    'savedAt': 'saved_at',
    'snapshotAt': 'snapshot_at',
    'snapshotSource': 'snapshot_source',
    'editedSinceSaved': 'edited_since_saved',
    'contentHidden': 'content_hidden',
  },
);

Map<String, dynamic> _$SavedMessageItemResponseToJson(
  SavedMessageItemResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'kind': instance.kind,
  'name': instance.name,
  'tags': instance.tags,
  'saved_at': instance.savedAt.toIso8601String(),
  'snapshot_at': instance.snapshotAt?.toIso8601String(),
  'snapshot': instance.snapshot,
  'snapshot_source': instance.snapshotSource,
  'source': instance.source,
  'available': instance.available,
  'edited_since_saved': ?instance.editedSinceSaved,
  'content_hidden': ?instance.contentHidden,
  'message': instance.message,
  'origin': instance.origin,
};
