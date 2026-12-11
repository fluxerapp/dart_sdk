// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'favorite_item_response.dart';
import 'non_negative_safe_integer_type.dart';
import 'saved_message_item_response.dart';

part 'any_favorites_search_response.g.dart';

class AnyFavoritesSearchResponse {
  final Map<String, dynamic> _json;

  const AnyFavoritesSearchResponse(this._json);

  factory AnyFavoritesSearchResponse.fromJson(Map<String, dynamic> json) =>
      AnyFavoritesSearchResponse(json);

  Map<String, dynamic> toJson() => _json;

  AnyFavoritesSearchResponseFavoritesSearchResponse
  toFavoritesSearchResponse() =>
      AnyFavoritesSearchResponseFavoritesSearchResponse.fromJson(_json);
  AnyFavoritesSearchResponseSavedMessageSearchResponse
  toSavedMessageSearchResponse() =>
      AnyFavoritesSearchResponseSavedMessageSearchResponse.fromJson(_json);
}

@JsonSerializable()
class AnyFavoritesSearchResponseFavoritesSearchResponse {
  @JsonKey(defaultValue: <FavoriteItemResponse>[])
  final List<FavoriteItemResponse> items;
  @JsonKey(includeIfNull: true, name: 'next_cursor')
  final String? nextCursor;
  @JsonKey(defaultValue: false)
  final bool partial;
  @JsonKey(defaultValue: 0)
  final NonNegativeSafeIntegerType scanned;

  const AnyFavoritesSearchResponseFavoritesSearchResponse({
    required this.items,
    required this.nextCursor,
    required this.partial,
    required this.scanned,
  });

  factory AnyFavoritesSearchResponseFavoritesSearchResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$AnyFavoritesSearchResponseFavoritesSearchResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AnyFavoritesSearchResponseFavoritesSearchResponseToJson(this);
}

@JsonSerializable()
class AnyFavoritesSearchResponseSavedMessageSearchResponse {
  @JsonKey(defaultValue: <SavedMessageItemResponse>[])
  final List<SavedMessageItemResponse> items;
  @JsonKey(includeIfNull: true, name: 'next_cursor')
  final String? nextCursor;
  @JsonKey(defaultValue: false)
  final bool partial;
  @JsonKey(defaultValue: 0)
  final NonNegativeSafeIntegerType scanned;

  const AnyFavoritesSearchResponseSavedMessageSearchResponse({
    required this.items,
    required this.nextCursor,
    required this.partial,
    required this.scanned,
  });

  factory AnyFavoritesSearchResponseSavedMessageSearchResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$AnyFavoritesSearchResponseSavedMessageSearchResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AnyFavoritesSearchResponseSavedMessageSearchResponseToJson(this);
}
