// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_item_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FavoriteItemListResponse _$FavoriteItemListResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('FavoriteItemListResponse', json, ($checkedConvert) {
  final val = FavoriteItemListResponse(
    items: $checkedConvert(
      'items',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) => FavoriteItemResponse.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
    ),
    nextCursor: $checkedConvert('next_cursor', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'nextCursor': 'next_cursor'});

Map<String, dynamic> _$FavoriteItemListResponseToJson(
  FavoriteItemListResponse instance,
) => <String, dynamic>{
  'items': instance.items,
  'next_cursor': instance.nextCursor,
};
