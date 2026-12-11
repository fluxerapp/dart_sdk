// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'int32_type.dart';
import 'gif_media_format_input.dart';

part 'favorite_item_request_preview.g.dart';

@JsonSerializable()
class FavoriteItemRequestPreview {
  const FavoriteItemRequestPreview({
    this.width,
    this.height,
    this.contentType,
    this.proxyUrl,
    this.placeholder,
    this.media,
  });

  factory FavoriteItemRequestPreview.fromJson(Map<String, Object?> json) =>
      _$FavoriteItemRequestPreviewFromJson(json);

  @JsonKey(includeIfNull: false)
  final Int32Type? width;
  @JsonKey(includeIfNull: false)
  final Int32Type? height;
  @JsonKey(includeIfNull: false, name: 'content_type')
  final String? contentType;
  @JsonKey(includeIfNull: false, name: 'proxy_url')
  final String? proxyUrl;
  @JsonKey(includeIfNull: false)
  final String? placeholder;
  @JsonKey(includeIfNull: false)
  final Map<String, GifMediaFormatInput>? media;

  Map<String, Object?> toJson() => _$FavoriteItemRequestPreviewToJson(this);
}
