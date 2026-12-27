// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_string_type.dart';
import 'favorite_kind.dart';
import 'gif_media_format.dart';
import 'favorite_item_response_source.dart';
import 'favorite_item_status.dart';
import 'non_negative_safe_integer_type.dart';
import 'saved_message_item_response_snapshot_snapshot.dart';
import 'saved_message_item_response_snapshot_source_snapshot_source.dart';
import 'saved_message_item_response_source.dart';
import 'saved_message_item_response_message.dart';
import 'saved_message_item_response_origin.dart';

part 'any_favorite_item_response.g.dart';

class AnyFavoriteItemResponse {
  final Map<String, dynamic> _json;

  const AnyFavoriteItemResponse(this._json);

  factory AnyFavoriteItemResponse.fromJson(Map<String, dynamic> json) =>
      AnyFavoriteItemResponse(json);

  Map<String, dynamic> toJson() => _json;

  AnyFavoriteItemResponseFavoriteItemResponse toFavoriteItemResponse() =>
      AnyFavoriteItemResponseFavoriteItemResponse.fromJson(_json);
  AnyFavoriteItemResponseSavedMessageItemResponse
  toSavedMessageItemResponse() =>
      AnyFavoriteItemResponseSavedMessageItemResponse.fromJson(_json);
}

@JsonSerializable()
class AnyFavoriteItemResponseFavoriteItemResponse {
  @JsonKey(defaultValue: '')
  final SnowflakeStringType id;
  @JsonKey(defaultValue: FavoriteKind.$unknown)
  final FavoriteKind kind;
  @JsonKey(defaultValue: '')
  final String name;
  @JsonKey(includeIfNull: true, name: 'alt_text')
  final String? altText;
  @JsonKey(defaultValue: <String>[])
  final List<String> tags;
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
  @JsonKey(name: 'send_as', defaultValue: '')
  final String sendAs;
  @JsonKey(defaultValue: FavoriteItemStatus.$unknown)
  final FavoriteItemStatus status;
  @JsonKey(defaultValue: false)
  final bool stored;
  @JsonKey(includeIfNull: true, name: 'kept_until')
  final DateTime? keptUntil;
  @JsonKey(name: 'copy_expired', defaultValue: false)
  final bool copyExpired;
  @JsonKey(defaultValue: 0)
  final NonNegativeSafeIntegerType size;
  @JsonKey(name: 'favorited_at', defaultValue: _$missingDateTime)
  final DateTime favoritedAt;
  @JsonKey(includeIfNull: true, name: 'last_used_at')
  final DateTime? lastUsedAt;

  const AnyFavoriteItemResponseFavoriteItemResponse({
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

  factory AnyFavoriteItemResponseFavoriteItemResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$AnyFavoriteItemResponseFavoriteItemResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AnyFavoriteItemResponseFavoriteItemResponseToJson(this);
}

@JsonSerializable()
class AnyFavoriteItemResponseSavedMessageItemResponse {
  @JsonKey(defaultValue: '')
  final SnowflakeStringType id;
  @JsonKey(defaultValue: '')
  final String kind;
  @JsonKey(includeIfNull: true)
  final String? name;
  @JsonKey(defaultValue: <String>[])
  final List<String> tags;
  @JsonKey(name: 'saved_at', defaultValue: _$missingDateTime)
  final DateTime savedAt;
  @JsonKey(includeIfNull: true, name: 'snapshot_at')
  final DateTime? snapshotAt;
  @JsonKey(defaultValue: SavedMessageItemResponseSnapshotSnapshot.$unknown)
  final SavedMessageItemResponseSnapshotSnapshot snapshot;
  @JsonKey(includeIfNull: true, name: 'snapshot_source')
  final SavedMessageItemResponseSnapshotSourceSnapshotSource? snapshotSource;
  @JsonKey(defaultValue: _$missingSavedMessageItemResponseSource)
  final SavedMessageItemResponseSource source;
  @JsonKey(defaultValue: false)
  final bool available;
  @JsonKey(includeIfNull: false, name: 'edited_since_saved')
  final bool? editedSinceSaved;
  @JsonKey(includeIfNull: false, name: 'content_hidden')
  final bool? contentHidden;
  @JsonKey(includeIfNull: true)
  final SavedMessageItemResponseMessage? message;
  @JsonKey(defaultValue: _$missingSavedMessageItemResponseOrigin)
  final SavedMessageItemResponseOrigin origin;

  const AnyFavoriteItemResponseSavedMessageItemResponse({
    required this.id,
    required this.kind,
    required this.name,
    required this.tags,
    required this.savedAt,
    required this.snapshotAt,
    required this.snapshot,
    required this.snapshotSource,
    required this.source,
    required this.available,
    this.editedSinceSaved,
    this.contentHidden,
    required this.message,
    required this.origin,
  });

  factory AnyFavoriteItemResponseSavedMessageItemResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$AnyFavoriteItemResponseSavedMessageItemResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AnyFavoriteItemResponseSavedMessageItemResponseToJson(this);
}

DateTime _$missingDateTime() =>
    DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);

FavoriteItemResponseSource _$missingFavoriteItemResponseSource() =>
    FavoriteItemResponseSource.fromJson(const <String, dynamic>{});

SavedMessageItemResponseOrigin _$missingSavedMessageItemResponseOrigin() =>
    SavedMessageItemResponseOrigin.fromJson(const <String, dynamic>{});

SavedMessageItemResponseSource _$missingSavedMessageItemResponseSource() =>
    SavedMessageItemResponseSource.fromJson(const <String, dynamic>{});
