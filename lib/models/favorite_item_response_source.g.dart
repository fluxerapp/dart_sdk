// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_item_response_source.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FavoriteItemResponseSource _$FavoriteItemResponseSourceFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'FavoriteItemResponseSource',
  json,
  ($checkedConvert) {
    final val = FavoriteItemResponseSource(
      type: $checkedConvert(
        'type',
        (v) => v == null
            ? FavoriteItemResponseSourceTypeType.$unknown
            : FavoriteItemResponseSourceTypeType.fromJson(v as String),
      ),
      channelId: $checkedConvert(
        'channel_id',
        (v) => v as SnowflakeStringType?,
      ),
      messageId: $checkedConvert(
        'message_id',
        (v) => v as SnowflakeStringType?,
      ),
      attachmentId: $checkedConvert(
        'attachment_id',
        (v) => v as SnowflakeStringType?,
      ),
      embedIndex: $checkedConvert('embed_index', (v) => (v as num?)?.toInt()),
      embedMedia: $checkedConvert(
        'embed_media',
        (v) => v == null
            ? null
            : FavoriteItemResponseSourceEmbedMediaEmbedMedia.fromJson(
                v as String,
              ),
      ),
      provider: $checkedConvert('provider', (v) => v as String?),
      slug: $checkedConvert('slug', (v) => v as String?),
      url: $checkedConvert('url', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'channelId': 'channel_id',
    'messageId': 'message_id',
    'attachmentId': 'attachment_id',
    'embedIndex': 'embed_index',
    'embedMedia': 'embed_media',
  },
);

Map<String, dynamic> _$FavoriteItemResponseSourceToJson(
  FavoriteItemResponseSource instance,
) => <String, dynamic>{
  'type': instance.type,
  'channel_id': instance.channelId,
  'message_id': instance.messageId,
  'attachment_id': instance.attachmentId,
  'embed_index': instance.embedIndex,
  'embed_media': instance.embedMedia,
  'provider': instance.provider,
  'slug': instance.slug,
  'url': instance.url,
};
