// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'favorite_item_response.dart';
import 'non_negative_safe_integer_type.dart';

part 'favorites_search_response.g.dart';

@JsonSerializable()
class FavoritesSearchResponse {
  const FavoritesSearchResponse({
    required this.items,
    required this.nextCursor,
    required this.partial,
    required this.scanned,
  });

  factory FavoritesSearchResponse.fromJson(Map<String, Object?> json) =>
      _$FavoritesSearchResponseFromJson(json);

  @JsonKey(defaultValue: <FavoriteItemResponse>[])
  final List<FavoriteItemResponse> items;

  /// Pass as cursor for the next page, null at the end
  @JsonKey(includeIfNull: true, name: 'next_cursor')
  final String? nextCursor;

  /// True when only the newest items were searched
  @JsonKey(defaultValue: false)
  final bool partial;

  /// How many of the newest items were searched when partial is true
  @JsonKey(defaultValue: 0)
  final NonNegativeSafeIntegerType scanned;

  Map<String, Object?> toJson() => _$FavoritesSearchResponseToJson(this);
}
