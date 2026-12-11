// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_item_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FavoriteItemRequest _$FavoriteItemRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'FavoriteItemRequest',
      json,
      ($checkedConvert) {
        final val = FavoriteItemRequest._(
          source: $checkedConvert(
            'source',
            (v) => v == null
                ? _$missingFavoriteItemRequestSourceSource()
                : FavoriteItemRequestSourceSource.fromJson(
                    v as Map<String, dynamic>,
                  ),
          ),
          kindValue: $checkedConvert(
            'kind',
            (v) => v == null
                ? null
                : FavoriteItemRequestKindKind.fromJson(v as String),
          ),
          nameValue: $checkedConvert('name', (v) => v as String?),
          altTextValue: $checkedConvert('alt_text', (v) => v as String?),
          tagsValue: $checkedConvert(
            'tags',
            (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
          ),
          previewValue: $checkedConvert(
            'preview',
            (v) => v == null
                ? null
                : FavoriteItemRequestPreview.fromJson(
                    v as Map<String, dynamic>,
                  ),
          ),
          nonceValue: $checkedConvert('nonce', (v) => v as String?),
          favoritedAtValue: $checkedConvert(
            'favorited_at',
            (v) => v == null ? null : DateTime.parse(v as String),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'kindValue': 'kind',
        'nameValue': 'name',
        'altTextValue': 'alt_text',
        'tagsValue': 'tags',
        'previewValue': 'preview',
        'nonceValue': 'nonce',
        'favoritedAtValue': 'favorited_at',
      },
    );

Map<String, dynamic> _$FavoriteItemRequestToJson(
  FavoriteItemRequest instance,
) => <String, dynamic>{
  'source': instance.source,
  'kind': ?instance.kindValue,
  'name': ?instance.nameValue,
  'alt_text': ?instance.altTextValue,
  'tags': ?instance.tagsValue,
  'preview': ?instance.previewValue,
  'nonce': ?instance.nonceValue,
  'favorited_at': ?instance.favoritedAtValue?.toIso8601String(),
};
