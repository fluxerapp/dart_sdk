// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'any_favorite_item_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AnyFavoriteItemResponseFavoriteItemResponse
_$AnyFavoriteItemResponseFavoriteItemResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AnyFavoriteItemResponseFavoriteItemResponse',
  json,
  ($checkedConvert) {
    final val = AnyFavoriteItemResponseFavoriteItemResponse(
      id: $checkedConvert('id', (v) => v as SnowflakeStringType? ?? ''),
      kind: $checkedConvert(
        'kind',
        (v) => v == null
            ? FavoriteKind.$unknown
            : FavoriteKind.fromJson(v as String),
      ),
      name: $checkedConvert('name', (v) => v as String? ?? ''),
      altText: $checkedConvert('alt_text', (v) => v as String?),
      tags: $checkedConvert(
        'tags',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      ),
      url: $checkedConvert('url', (v) => v as String? ?? ''),
      proxyUrl: $checkedConvert('proxy_url', (v) => v as String?),
      width: $checkedConvert('width', (v) => (v as num?)?.toInt()),
      height: $checkedConvert('height', (v) => (v as num?)?.toInt()),
      duration: $checkedConvert('duration', (v) => v as num?),
      contentType: $checkedConvert('content_type', (v) => v as String?),
      contentHash: $checkedConvert('content_hash', (v) => v as String?),
      placeholder: $checkedConvert('placeholder', (v) => v as String?),
      nsfw: $checkedConvert('nsfw', (v) => v as bool? ?? false),
      isGifv: $checkedConvert('is_gifv', (v) => v as bool? ?? false),
      media: $checkedConvert(
        'media',
        (v) => (v as Map<String, dynamic>?)?.map(
          (k, e) =>
              MapEntry(k, GifMediaFormat.fromJson(e as Map<String, dynamic>)),
        ),
      ),
      source: $checkedConvert(
        'source',
        (v) => v == null
            ? _$missingFavoriteItemResponseSource()
            : FavoriteItemResponseSource.fromJson(v as Map<String, dynamic>),
      ),
      sendAs: $checkedConvert('send_as', (v) => v as String? ?? ''),
      status: $checkedConvert(
        'status',
        (v) => v == null
            ? FavoriteItemStatus.$unknown
            : FavoriteItemStatus.fromJson(v as String),
      ),
      stored: $checkedConvert('stored', (v) => v as bool? ?? false),
      keptUntil: $checkedConvert(
        'kept_until',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      copyExpired: $checkedConvert('copy_expired', (v) => v as bool? ?? false),
      size: $checkedConvert('size', (v) => (v as num?)?.toInt() ?? 0),
      favoritedAt: $checkedConvert(
        'favorited_at',
        (v) => v == null ? _$missingDateTime() : DateTime.parse(v as String),
      ),
      lastUsedAt: $checkedConvert(
        'last_used_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'altText': 'alt_text',
    'proxyUrl': 'proxy_url',
    'contentType': 'content_type',
    'contentHash': 'content_hash',
    'isGifv': 'is_gifv',
    'sendAs': 'send_as',
    'keptUntil': 'kept_until',
    'copyExpired': 'copy_expired',
    'favoritedAt': 'favorited_at',
    'lastUsedAt': 'last_used_at',
  },
);

Map<String, dynamic> _$AnyFavoriteItemResponseFavoriteItemResponseToJson(
  AnyFavoriteItemResponseFavoriteItemResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'kind': instance.kind,
  'name': instance.name,
  'alt_text': instance.altText,
  'tags': instance.tags,
  'url': instance.url,
  'proxy_url': instance.proxyUrl,
  'width': instance.width,
  'height': instance.height,
  'duration': instance.duration,
  'content_type': instance.contentType,
  'content_hash': instance.contentHash,
  'placeholder': instance.placeholder,
  'nsfw': instance.nsfw,
  'is_gifv': instance.isGifv,
  'media': instance.media,
  'source': instance.source,
  'send_as': instance.sendAs,
  'status': instance.status,
  'stored': instance.stored,
  'kept_until': instance.keptUntil?.toIso8601String(),
  'copy_expired': instance.copyExpired,
  'size': instance.size,
  'favorited_at': instance.favoritedAt.toIso8601String(),
  'last_used_at': instance.lastUsedAt?.toIso8601String(),
};

AnyFavoriteItemResponseSavedMessageItemResponse
_$AnyFavoriteItemResponseSavedMessageItemResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AnyFavoriteItemResponseSavedMessageItemResponse',
  json,
  ($checkedConvert) {
    final val = AnyFavoriteItemResponseSavedMessageItemResponse(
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
      editedSinceSaved: $checkedConvert(
        'edited_since_saved',
        (v) => v as bool?,
      ),
      contentHidden: $checkedConvert('content_hidden', (v) => v as bool?),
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

Map<String, dynamic> _$AnyFavoriteItemResponseSavedMessageItemResponseToJson(
  AnyFavoriteItemResponseSavedMessageItemResponse instance,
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
