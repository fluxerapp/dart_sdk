// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_item_request_preview.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FavoriteItemRequestPreview _$FavoriteItemRequestPreviewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('FavoriteItemRequestPreview', json, ($checkedConvert) {
  final val = FavoriteItemRequestPreview(
    width: $checkedConvert('width', (v) => (v as num?)?.toInt()),
    height: $checkedConvert('height', (v) => (v as num?)?.toInt()),
    contentType: $checkedConvert('content_type', (v) => v as String?),
    proxyUrl: $checkedConvert('proxy_url', (v) => v as String?),
    placeholder: $checkedConvert('placeholder', (v) => v as String?),
    media: $checkedConvert(
      'media',
      (v) => (v as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(
          k,
          GifMediaFormatInput.fromJson(e as Map<String, dynamic>),
        ),
      ),
    ),
  );
  return val;
}, fieldKeyMap: const {'contentType': 'content_type', 'proxyUrl': 'proxy_url'});

Map<String, dynamic> _$FavoriteItemRequestPreviewToJson(
  FavoriteItemRequestPreview instance,
) => <String, dynamic>{
  'width': ?instance.width,
  'height': ?instance.height,
  'content_type': ?instance.contentType,
  'proxy_url': ?instance.proxyUrl,
  'placeholder': ?instance.placeholder,
  'media': ?instance.media,
};
