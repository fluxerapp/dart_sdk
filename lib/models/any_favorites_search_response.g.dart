// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'any_favorites_search_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AnyFavoritesSearchResponseFavoritesSearchResponse
_$AnyFavoritesSearchResponseFavoritesSearchResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AnyFavoritesSearchResponseFavoritesSearchResponse', json, (
  $checkedConvert,
) {
  final val = AnyFavoritesSearchResponseFavoritesSearchResponse(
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
    partial: $checkedConvert('partial', (v) => v as bool? ?? false),
    scanned: $checkedConvert('scanned', (v) => (v as num?)?.toInt() ?? 0),
  );
  return val;
}, fieldKeyMap: const {'nextCursor': 'next_cursor'});

Map<String, dynamic> _$AnyFavoritesSearchResponseFavoritesSearchResponseToJson(
  AnyFavoritesSearchResponseFavoritesSearchResponse instance,
) => <String, dynamic>{
  'items': instance.items,
  'next_cursor': instance.nextCursor,
  'partial': instance.partial,
  'scanned': instance.scanned,
};

AnyFavoritesSearchResponseSavedMessageSearchResponse
_$AnyFavoritesSearchResponseSavedMessageSearchResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AnyFavoritesSearchResponseSavedMessageSearchResponse',
  json,
  ($checkedConvert) {
    final val = AnyFavoritesSearchResponseSavedMessageSearchResponse(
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
      partial: $checkedConvert('partial', (v) => v as bool? ?? false),
      scanned: $checkedConvert('scanned', (v) => (v as num?)?.toInt() ?? 0),
    );
    return val;
  },
  fieldKeyMap: const {'nextCursor': 'next_cursor'},
);

Map<String, dynamic>
_$AnyFavoritesSearchResponseSavedMessageSearchResponseToJson(
  AnyFavoritesSearchResponseSavedMessageSearchResponse instance,
) => <String, dynamic>{
  'items': instance.items,
  'next_cursor': instance.nextCursor,
  'partial': instance.partial,
  'scanned': instance.scanned,
};
