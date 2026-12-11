// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_type.dart';

part 'bulk_unfavorite_request.g.dart';

@JsonSerializable()
class BulkUnfavoriteRequest {
  const BulkUnfavoriteRequest({required this.itemIds});

  factory BulkUnfavoriteRequest.fromJson(Map<String, Object?> json) =>
      _$BulkUnfavoriteRequestFromJson(json);

  /// Items to unfavorite
  @JsonKey(name: 'item_ids', defaultValue: <String>[])
  final List<SnowflakeType> itemIds;

  Map<String, Object?> toJson() => _$BulkUnfavoriteRequestToJson(this);
}
