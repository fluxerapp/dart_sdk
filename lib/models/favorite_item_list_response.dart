// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'favorite_item_response.dart';

part 'favorite_item_list_response.g.dart';

@JsonSerializable()
class FavoriteItemListResponse {
  const FavoriteItemListResponse({
    required this.items,
    required this.nextCursor,
  });

  factory FavoriteItemListResponse.fromJson(Map<String, Object?> json) =>
      _$FavoriteItemListResponseFromJson(json);

  @JsonKey(defaultValue: <FavoriteItemResponse>[])
  final List<FavoriteItemResponse> items;

  /// Pass as cursor for the next page, null at the end
  @JsonKey(includeIfNull: true, name: 'next_cursor')
  final String? nextCursor;

  Map<String, Object?> toJson() => _$FavoriteItemListResponseToJson(this);
}
