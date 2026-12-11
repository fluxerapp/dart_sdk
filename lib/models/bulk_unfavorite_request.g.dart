// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bulk_unfavorite_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BulkUnfavoriteRequest _$BulkUnfavoriteRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('BulkUnfavoriteRequest', json, ($checkedConvert) {
  final val = BulkUnfavoriteRequest(
    itemIds: $checkedConvert(
      'item_ids',
      (v) =>
          (v as List<dynamic>?)?.map((e) => e as SnowflakeType).toList() ?? [],
    ),
  );
  return val;
}, fieldKeyMap: const {'itemIds': 'item_ids'});

Map<String, dynamic> _$BulkUnfavoriteRequestToJson(
  BulkUnfavoriteRequest instance,
) => <String, dynamic>{'item_ids': instance.itemIds};
