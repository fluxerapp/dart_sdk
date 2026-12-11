// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'any_favorite_item_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AnyFavoriteItemListResponseFavoriteItemListResponse
_$AnyFavoriteItemListResponseFavoriteItemListResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AnyFavoriteItemListResponseFavoriteItemListResponse',
  json,
  ($checkedConvert) {
    final val = AnyFavoriteItemListResponseFavoriteItemListResponse(
      items: $checkedConvert(
        'items',
        (v) =>
            (v as List<dynamic>?)
                ?.map(
                  (e) =>
                      FavoriteItemResponse.fromJson(e as Map<String, dynamic>),
                )
                .toList() ??
            [],
      ),
      nextCursor: $checkedConvert('next_cursor', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {'nextCursor': 'next_cursor'},
);

Map<String, dynamic>
_$AnyFavoriteItemListResponseFavoriteItemListResponseToJson(
  AnyFavoriteItemListResponseFavoriteItemListResponse instance,
) => <String, dynamic>{
  'items': instance.items,
  'next_cursor': instance.nextCursor,
};

AnyFavoriteItemListResponseSavedMessageItemListResponse
_$AnyFavoriteItemListResponseSavedMessageItemListResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AnyFavoriteItemListResponseSavedMessageItemListResponse',
  json,
  ($checkedConvert) {
    final val = AnyFavoriteItemListResponseSavedMessageItemListResponse(
      items: $checkedConvert(
        'items',
        (v) =>
            (v as List<dynamic>?)
                ?.map(
                  (e) => SavedMessageItemResponse.fromJson(
                    e as Map<String, dynamic>,
                  ),
                )
                .toList() ??
            [],
      ),
      nextCursor: $checkedConvert('next_cursor', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {'nextCursor': 'next_cursor'},
);

Map<String, dynamic>
_$AnyFavoriteItemListResponseSavedMessageItemListResponseToJson(
  AnyFavoriteItemListResponseSavedMessageItemListResponse instance,
) => <String, dynamic>{
  'items': instance.items,
  'next_cursor': instance.nextCursor,
};
