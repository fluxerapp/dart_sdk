// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_message_item_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SavedMessageItemListResponse _$SavedMessageItemListResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SavedMessageItemListResponse', json, ($checkedConvert) {
  final val = SavedMessageItemListResponse(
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
}, fieldKeyMap: const {'nextCursor': 'next_cursor'});

Map<String, dynamic> _$SavedMessageItemListResponseToJson(
  SavedMessageItemListResponse instance,
) => <String, dynamic>{
  'items': instance.items,
  'next_cursor': instance.nextCursor,
};
