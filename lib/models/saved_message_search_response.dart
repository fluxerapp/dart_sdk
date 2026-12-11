// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'non_negative_safe_integer_type.dart';
import 'saved_message_item_response.dart';

part 'saved_message_search_response.g.dart';

@JsonSerializable()
class SavedMessageSearchResponse {
  const SavedMessageSearchResponse({
    required this.items,
    required this.nextCursor,
    required this.partial,
    required this.scanned,
  });

  factory SavedMessageSearchResponse.fromJson(Map<String, Object?> json) =>
      _$SavedMessageSearchResponseFromJson(json);

  @JsonKey(defaultValue: <SavedMessageItemResponse>[])
  final List<SavedMessageItemResponse> items;

  /// Pass as cursor for the next page, null at the end
  @JsonKey(includeIfNull: true, name: 'next_cursor')
  final String? nextCursor;

  /// True when only the newest bookmarks were searched
  @JsonKey(defaultValue: false)
  final bool partial;

  /// How many of the newest bookmarks were searched when partial is true
  @JsonKey(defaultValue: 0)
  final NonNegativeSafeIntegerType scanned;

  Map<String, Object?> toJson() => _$SavedMessageSearchResponseToJson(this);
}
