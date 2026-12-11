// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_item_request_source_source.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FavoriteItemRequestSourceSourceVariant1
_$FavoriteItemRequestSourceSourceVariant1FromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'FavoriteItemRequestSourceSourceVariant1',
      json,
      ($checkedConvert) {
        final val = FavoriteItemRequestSourceSourceVariant1(
          type: $checkedConvert('type', (v) => v as String? ?? ''),
          channelId: $checkedConvert(
            'channel_id',
            (v) => v as SnowflakeType? ?? '',
          ),
          messageId: $checkedConvert(
            'message_id',
            (v) => v as SnowflakeType? ?? '',
          ),
          attachmentId: $checkedConvert(
            'attachment_id',
            (v) => v as SnowflakeType? ?? '',
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'channelId': 'channel_id',
        'messageId': 'message_id',
        'attachmentId': 'attachment_id',
      },
    );

Map<String, dynamic> _$FavoriteItemRequestSourceSourceVariant1ToJson(
  FavoriteItemRequestSourceSourceVariant1 instance,
) => <String, dynamic>{
  'type': instance.type,
  'channel_id': instance.channelId,
  'message_id': instance.messageId,
  'attachment_id': instance.attachmentId,
};

FavoriteItemRequestSourceSourceVariant2
_$FavoriteItemRequestSourceSourceVariant2FromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'FavoriteItemRequestSourceSourceVariant2',
      json,
      ($checkedConvert) {
        final val = FavoriteItemRequestSourceSourceVariant2(
          type: $checkedConvert('type', (v) => v as String? ?? ''),
          channelId: $checkedConvert(
            'channel_id',
            (v) => v as SnowflakeType? ?? '',
          ),
          messageId: $checkedConvert(
            'message_id',
            (v) => v as SnowflakeType? ?? '',
          ),
          embedIndex: $checkedConvert(
            'embed_index',
            (v) => (v as num?)?.toInt() ?? 0,
          ),
          media: $checkedConvert(
            'media',
            (v) => v == null
                ? null
                : FavoriteItemRequestSourceSourceVariant2MediaMedia.fromJson(
                    v as String,
                  ),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'channelId': 'channel_id',
        'messageId': 'message_id',
        'embedIndex': 'embed_index',
      },
    );

Map<String, dynamic> _$FavoriteItemRequestSourceSourceVariant2ToJson(
  FavoriteItemRequestSourceSourceVariant2 instance,
) => <String, dynamic>{
  'type': instance.type,
  'channel_id': instance.channelId,
  'message_id': instance.messageId,
  'embed_index': instance.embedIndex,
  'media': ?instance.media,
};

FavoriteItemRequestSourceSourceVariant3
_$FavoriteItemRequestSourceSourceVariant3FromJson(Map<String, dynamic> json) =>
    $checkedCreate('FavoriteItemRequestSourceSourceVariant3', json, (
      $checkedConvert,
    ) {
      final val = FavoriteItemRequestSourceSourceVariant3(
        type: $checkedConvert('type', (v) => v as String? ?? ''),
        provider: $checkedConvert('provider', (v) => v as String? ?? ''),
        slug: $checkedConvert('slug', (v) => v as String? ?? ''),
        url: $checkedConvert('url', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$FavoriteItemRequestSourceSourceVariant3ToJson(
  FavoriteItemRequestSourceSourceVariant3 instance,
) => <String, dynamic>{
  'type': instance.type,
  'provider': instance.provider,
  'slug': instance.slug,
  'url': ?instance.url,
};

FavoriteItemRequestSourceSourceVariant4
_$FavoriteItemRequestSourceSourceVariant4FromJson(Map<String, dynamic> json) =>
    $checkedCreate('FavoriteItemRequestSourceSourceVariant4', json, (
      $checkedConvert,
    ) {
      final val = FavoriteItemRequestSourceSourceVariant4(
        type: $checkedConvert('type', (v) => v as String? ?? ''),
        url: $checkedConvert('url', (v) => v as String? ?? ''),
      );
      return val;
    });

Map<String, dynamic> _$FavoriteItemRequestSourceSourceVariant4ToJson(
  FavoriteItemRequestSourceSourceVariant4 instance,
) => <String, dynamic>{'type': instance.type, 'url': instance.url};

FavoriteItemRequestSourceSourceVariant5
_$FavoriteItemRequestSourceSourceVariant5FromJson(
  Map<String, dynamic> json,
) => $checkedCreate('FavoriteItemRequestSourceSourceVariant5', json, (
  $checkedConvert,
) {
  final val = FavoriteItemRequestSourceSourceVariant5(
    type: $checkedConvert('type', (v) => v as String? ?? ''),
    channelId: $checkedConvert('channel_id', (v) => v as SnowflakeType? ?? ''),
    messageId: $checkedConvert('message_id', (v) => v as SnowflakeType? ?? ''),
  );
  return val;
}, fieldKeyMap: const {'channelId': 'channel_id', 'messageId': 'message_id'});

Map<String, dynamic> _$FavoriteItemRequestSourceSourceVariant5ToJson(
  FavoriteItemRequestSourceSourceVariant5 instance,
) => <String, dynamic>{
  'type': instance.type,
  'channel_id': instance.channelId,
  'message_id': instance.messageId,
};
