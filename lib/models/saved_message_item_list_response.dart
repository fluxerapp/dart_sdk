// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'saved_message_item_response.dart';

part 'saved_message_item_list_response.g.dart';

@JsonSerializable()
class SavedMessageItemListResponse {
  const SavedMessageItemListResponse({
    required this.items,
    required this.nextCursor,
  });

  factory SavedMessageItemListResponse.fromJson(Map<String, Object?> json) =>
      _$SavedMessageItemListResponseFromJson(json);

  @JsonKey(defaultValue: <SavedMessageItemResponse>[])
  final List<SavedMessageItemResponse> items;

  /// Pass as cursor for the next page, null at the end
  @JsonKey(includeIfNull: true, name: 'next_cursor')
  final String? nextCursor;

  Map<String, Object?> toJson() => _$SavedMessageItemListResponseToJson(this);
}
