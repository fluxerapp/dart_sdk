// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'json_nullable.dart';

import 'favorite_item_request_kind_kind.dart';
import 'favorite_item_request_preview.dart';
import 'favorite_item_request_source_source.dart';

part 'favorite_item_request.g.dart';

@JsonSerializable(constructor: '_')
class FavoriteItemRequest {
  FavoriteItemRequest({
    required this.source,
    JsonNullable<FavoriteItemRequestKindKind> kind =
        const JsonNullable<FavoriteItemRequestKindKind>.undefined(),
    JsonNullable<String> name = const JsonNullable<String>.undefined(),
    JsonNullable<String> altText = const JsonNullable<String>.undefined(),
    JsonNullable<List<String>> tags =
        const JsonNullable<List<String>>.undefined(),
    JsonNullable<FavoriteItemRequestPreview> preview =
        const JsonNullable<FavoriteItemRequestPreview>.undefined(),
    JsonNullable<String> nonce = const JsonNullable<String>.undefined(),
    JsonNullable<DateTime> favoritedAt =
        const JsonNullable<DateTime>.undefined(),
  }) : kind = kind,
       kindValue = kind.value,
       _kindPresent = kind.isPresent,
       name = name,
       nameValue = name.value,
       _namePresent = name.isPresent,
       altText = altText,
       altTextValue = altText.value,
       _altTextPresent = altText.isPresent,
       tags = tags,
       tagsValue = tags.value,
       _tagsPresent = tags.isPresent,
       preview = preview,
       previewValue = preview.value,
       _previewPresent = preview.isPresent,
       nonce = nonce,
       nonceValue = nonce.value,
       _noncePresent = nonce.isPresent,
       favoritedAt = favoritedAt,
       favoritedAtValue = favoritedAt.value,
       _favoritedAtPresent = favoritedAt.isPresent;

  const FavoriteItemRequest._({
    required this.source,
    this.kindValue,
    this.nameValue,
    this.altTextValue,
    this.tagsValue,
    this.previewValue,
    this.nonceValue,
    this.favoritedAtValue,
  }) : kind = const JsonNullable<FavoriteItemRequestKindKind>.undefined(),
       _kindPresent = false,
       name = const JsonNullable<String>.undefined(),
       _namePresent = false,
       altText = const JsonNullable<String>.undefined(),
       _altTextPresent = false,
       tags = const JsonNullable<List<String>>.undefined(),
       _tagsPresent = false,
       preview = const JsonNullable<FavoriteItemRequestPreview>.undefined(),
       _previewPresent = false,
       nonce = const JsonNullable<String>.undefined(),
       _noncePresent = false,
       favoritedAt = const JsonNullable<DateTime>.undefined(),
       _favoritedAtPresent = false;
  factory FavoriteItemRequest.patch(Map<String, Object?> json) =>
      FavoriteItemRequest.fromJson(json);

  factory FavoriteItemRequest.fromJson(Map<String, Object?> json) {
    final value = _$FavoriteItemRequestFromJson(json);
    return FavoriteItemRequest(
      source: value.source,
      kind: json.containsKey('kind')
          ? JsonNullable<FavoriteItemRequestKindKind>.of(value.kindValue)
          : const JsonNullable<FavoriteItemRequestKindKind>.undefined(),
      name: json.containsKey('name')
          ? JsonNullable<String>.of(value.nameValue)
          : const JsonNullable<String>.undefined(),
      altText: json.containsKey('alt_text')
          ? JsonNullable<String>.of(value.altTextValue)
          : const JsonNullable<String>.undefined(),
      tags: json.containsKey('tags')
          ? JsonNullable<List<String>>.of(value.tagsValue)
          : const JsonNullable<List<String>>.undefined(),
      preview: json.containsKey('preview')
          ? JsonNullable<FavoriteItemRequestPreview>.of(value.previewValue)
          : const JsonNullable<FavoriteItemRequestPreview>.undefined(),
      nonce: json.containsKey('nonce')
          ? JsonNullable<String>.of(value.nonceValue)
          : const JsonNullable<String>.undefined(),
      favoritedAt: json.containsKey('favorited_at')
          ? JsonNullable<DateTime>.of(value.favoritedAtValue)
          : const JsonNullable<DateTime>.undefined(),
    );
  }

  /// What to favorite
  @JsonKey(defaultValue: _$missingFavoriteItemRequestSourceSource)
  final FavoriteItemRequestSourceSource source;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<FavoriteItemRequestKindKind> kind;
  @JsonKey(includeIfNull: false, name: 'kind')
  final FavoriteItemRequestKindKind? kindValue;
  final bool _kindPresent;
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
  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<FavoriteItemRequestPreview> preview;
  @JsonKey(includeIfNull: false, name: 'preview')
  final FavoriteItemRequestPreview? previewValue;
  final bool _previewPresent;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<String> nonce;
  @JsonKey(includeIfNull: false, name: 'nonce')
  final String? nonceValue;
  final bool _noncePresent;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<DateTime> favoritedAt;
  @JsonKey(includeIfNull: false, name: 'favorited_at')
  final DateTime? favoritedAtValue;
  final bool _favoritedAtPresent;

  Map<String, Object?> toJson() {
    final json = _$FavoriteItemRequestToJson(this);
    if (_kindPresent) {
      json.putIfAbsent('kind', () => kindValue);
    }
    if (_namePresent) {
      json.putIfAbsent('name', () => nameValue);
    }
    if (_altTextPresent) {
      json.putIfAbsent('alt_text', () => altTextValue);
    }
    if (_tagsPresent) {
      json.putIfAbsent('tags', () => tagsValue);
    }
    if (_previewPresent) {
      json.putIfAbsent('preview', () => previewValue);
    }
    if (_noncePresent) {
      json.putIfAbsent('nonce', () => nonceValue);
    }
    if (_favoritedAtPresent) {
      json.putIfAbsent('favorited_at', () => favoritedAtValue);
    }
    return json;
  }
}

FavoriteItemRequestSourceSource _$missingFavoriteItemRequestSourceSource() =>
    FavoriteItemRequestSourceSource.fromJson(const <String, dynamic>{});
