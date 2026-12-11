// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_favorite_item_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateFavoriteItemRequest _$UpdateFavoriteItemRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'UpdateFavoriteItemRequest',
  json,
  ($checkedConvert) {
    final val = UpdateFavoriteItemRequest._(
      nameValue: $checkedConvert('name', (v) => v as String?),
      altTextValue: $checkedConvert('alt_text', (v) => v as String?),
      tagsValue: $checkedConvert(
        'tags',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'nameValue': 'name',
    'altTextValue': 'alt_text',
    'tagsValue': 'tags',
  },
);

Map<String, dynamic> _$UpdateFavoriteItemRequestToJson(
  UpdateFavoriteItemRequest instance,
) => <String, dynamic>{
  'name': ?instance.nameValue,
  'alt_text': ?instance.altTextValue,
  'tags': ?instance.tagsValue,
};
