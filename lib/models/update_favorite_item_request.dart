// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'json_nullable.dart';

part 'update_favorite_item_request.g.dart';

@JsonSerializable(constructor: '_')
class UpdateFavoriteItemRequest {
  UpdateFavoriteItemRequest({
    JsonNullable<String> name = const JsonNullable<String>.undefined(),
    JsonNullable<String> altText = const JsonNullable<String>.undefined(),
    JsonNullable<List<String>> tags =
        const JsonNullable<List<String>>.undefined(),
  }) : name = name,
       nameValue = name.value,
       _namePresent = name.isPresent,
       altText = altText,
       altTextValue = altText.value,
       _altTextPresent = altText.isPresent,
       tags = tags,
       tagsValue = tags.value,
       _tagsPresent = tags.isPresent;

  const UpdateFavoriteItemRequest._({
    this.nameValue,
    this.altTextValue,
    this.tagsValue,
  }) : name = const JsonNullable<String>.undefined(),
       _namePresent = false,
       altText = const JsonNullable<String>.undefined(),
       _altTextPresent = false,
       tags = const JsonNullable<List<String>>.undefined(),
       _tagsPresent = false;
  factory UpdateFavoriteItemRequest.patch(Map<String, Object?> json) =>
      UpdateFavoriteItemRequest.fromJson(json);

  factory UpdateFavoriteItemRequest.fromJson(Map<String, Object?> json) {
    final value = _$UpdateFavoriteItemRequestFromJson(json);
    return UpdateFavoriteItemRequest(
      name: json.containsKey('name')
          ? JsonNullable<String>.of(value.nameValue)
          : const JsonNullable<String>.undefined(),
      altText: json.containsKey('alt_text')
          ? JsonNullable<String>.of(value.altTextValue)
          : const JsonNullable<String>.undefined(),
      tags: json.containsKey('tags')
          ? JsonNullable<List<String>>.of(value.tagsValue)
          : const JsonNullable<List<String>>.undefined(),
    );
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<String> name;
  @JsonKey(includeIfNull: false, name: 'name')
  final String? nameValue;
  final bool _namePresent;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<String> altText;
  @JsonKey(includeIfNull: false, name: 'alt_text')
  final String? altTextValue;
  final bool _altTextPresent;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<List<String>> tags;
  @JsonKey(includeIfNull: false, name: 'tags')
  final List<String>? tagsValue;
  final bool _tagsPresent;

  Map<String, Object?> toJson() {
    final json = _$UpdateFavoriteItemRequestToJson(this);
    if (_namePresent) {
      json.putIfAbsent('name', () => nameValue);
    }
    if (_altTextPresent) {
      json.putIfAbsent('alt_text', () => altTextValue);
    }
    if (_tagsPresent) {
      json.putIfAbsent('tags', () => tagsValue);
    }
    return json;
  }
}
