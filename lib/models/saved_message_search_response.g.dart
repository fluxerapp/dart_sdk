// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_message_search_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SavedMessageSearchResponse _$SavedMessageSearchResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SavedMessageSearchResponse', json, ($checkedConvert) {
  final val = SavedMessageSearchResponse(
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
}, fieldKeyMap: const {'nextCursor': 'next_cursor'});

Map<String, dynamic> _$SavedMessageSearchResponseToJson(
  SavedMessageSearchResponse instance,
) => <String, dynamic>{
  'items': instance.items,
  'next_cursor': instance.nextCursor,
  'partial': instance.partial,
  'scanned': instance.scanned,
};
