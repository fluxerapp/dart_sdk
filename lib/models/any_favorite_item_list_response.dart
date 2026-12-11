// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'favorite_item_response.dart';
import 'saved_message_item_response.dart';

part 'any_favorite_item_list_response.g.dart';

class AnyFavoriteItemListResponse {
  final Map<String, dynamic> _json;

  const AnyFavoriteItemListResponse(this._json);

  factory AnyFavoriteItemListResponse.fromJson(Map<String, dynamic> json) =>
      AnyFavoriteItemListResponse(json);

  Map<String, dynamic> toJson() => _json;

  AnyFavoriteItemListResponseFavoriteItemListResponse
  toFavoriteItemListResponse() =>
      AnyFavoriteItemListResponseFavoriteItemListResponse.fromJson(_json);
  AnyFavoriteItemListResponseSavedMessageItemListResponse
  toSavedMessageItemListResponse() =>
      AnyFavoriteItemListResponseSavedMessageItemListResponse.fromJson(_json);
}

@JsonSerializable()
class AnyFavoriteItemListResponseFavoriteItemListResponse {
  @JsonKey(defaultValue: <FavoriteItemResponse>[])
  final List<FavoriteItemResponse> items;
  @JsonKey(includeIfNull: true, name: 'next_cursor')
  final String? nextCursor;

  const AnyFavoriteItemListResponseFavoriteItemListResponse({
    required this.items,
    required this.nextCursor,
  });

  factory AnyFavoriteItemListResponseFavoriteItemListResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$AnyFavoriteItemListResponseFavoriteItemListResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AnyFavoriteItemListResponseFavoriteItemListResponseToJson(this);
}

@JsonSerializable()
class AnyFavoriteItemListResponseSavedMessageItemListResponse {
  @JsonKey(defaultValue: <SavedMessageItemResponse>[])
  final List<SavedMessageItemResponse> items;
  @JsonKey(includeIfNull: true, name: 'next_cursor')
  final String? nextCursor;

  const AnyFavoriteItemListResponseSavedMessageItemListResponse({
    required this.items,
    required this.nextCursor,
  });

  factory AnyFavoriteItemListResponseSavedMessageItemListResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$AnyFavoriteItemListResponseSavedMessageItemListResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AnyFavoriteItemListResponseSavedMessageItemListResponseToJson(this);
}
