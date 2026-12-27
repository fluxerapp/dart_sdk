// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_item_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FavoriteItemResponse _$FavoriteItemResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'FavoriteItemResponse',
  json,
  ($checkedConvert) {
    final val = FavoriteItemResponse(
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

Map<String, dynamic> _$FavoriteItemResponseToJson(
  FavoriteItemResponse instance,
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
