// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'favorite_item_response_source.dart';
import 'favorite_item_status.dart';
import 'favorite_kind.dart';
import 'gif_media_format.dart';
import 'non_negative_safe_integer_type.dart';
import 'snowflake_string_type.dart';

part 'favorite_item_response.g.dart';

@JsonSerializable()
class FavoriteItemResponse {
  const FavoriteItemResponse({
    required this.id,
    required this.kind,
    required this.name,
    required this.altText,
    required this.tags,
    required this.url,
    required this.proxyUrl,
    required this.width,
    required this.height,
    required this.duration,
    required this.contentType,
    required this.contentHash,
    required this.placeholder,
    required this.nsfw,
    required this.isGifv,
    required this.media,
    required this.source,
    required this.sendAs,
    required this.status,
    required this.stored,
    required this.keptUntil,
    required this.copyExpired,
    required this.size,
    required this.favoritedAt,
    required this.lastUsedAt,
  });

  factory FavoriteItemResponse.fromJson(Map<String, Object?> json) =>
      _$FavoriteItemResponseFromJson(json);

  /// Item ID
  @JsonKey(defaultValue: '')
  final SnowflakeStringType id;
  @JsonKey(defaultValue: FavoriteKind.$unknown)
  final FavoriteKind kind;

  /// Name of the item
  @JsonKey(defaultValue: '')
  final String name;
  @JsonKey(includeIfNull: true, name: 'alt_text')
  final String? altText;
  @JsonKey(defaultValue: <String>[])
  final List<String> tags;

  /// The stored copy when there is one, else the original
  @JsonKey(defaultValue: '')
  final String url;
  @JsonKey(includeIfNull: true, name: 'proxy_url')
  final String? proxyUrl;
  @JsonKey(includeIfNull: true)
  final int? width;
  @JsonKey(includeIfNull: true)
  final int? height;
  @JsonKey(includeIfNull: true)
  final num? duration;
  @JsonKey(includeIfNull: true, name: 'content_type')
  final String? contentType;

  /// SHA-256 of the file in hex, when known
  @JsonKey(includeIfNull: true, name: 'content_hash')
  final String? contentHash;
  @JsonKey(includeIfNull: true)
  final String? placeholder;
  @JsonKey(defaultValue: false)
  final bool nsfw;
  @JsonKey(name: 'is_gifv', defaultValue: false)
  final bool isGifv;
  @JsonKey(includeIfNull: true)
  final Map<String, GifMediaFormat>? media;
  @JsonKey(defaultValue: _$missingFavoriteItemResponseSource)
  final FavoriteItemResponseSource source;

  /// Always link. Clients put the link in the message
  @JsonKey(name: 'send_as', defaultValue: '')
  final String sendAs;
  @JsonKey(defaultValue: FavoriteItemStatus.$unknown)
  final FavoriteItemStatus status;

  /// Whether the file is kept by Fluxer, for saved media copies and restored files
  @JsonKey(defaultValue: false)
  final bool stored;

  /// When the kept file expires unless the favorite is sent again, null when there is no expiry
  @JsonKey(includeIfNull: true, name: 'kept_until')
  final DateTime? keptUntil;

  /// Whether the kept file expired and was removed
  @JsonKey(name: 'copy_expired', defaultValue: false)
  final bool copyExpired;

  /// Size in bytes, 0 while unknown
  @JsonKey(defaultValue: 0)
  final NonNegativeSafeIntegerType size;
  @JsonKey(name: 'favorited_at', defaultValue: _$missingDateTime)
  final DateTime favoritedAt;
  @JsonKey(includeIfNull: true, name: 'last_used_at')
  final DateTime? lastUsedAt;

  Map<String, Object?> toJson() => _$FavoriteItemResponseToJson(this);
}

DateTime _$missingDateTime() =>
    DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);

FavoriteItemResponseSource _$missingFavoriteItemResponseSource() =>
    FavoriteItemResponseSource.fromJson(const <String, dynamic>{});
