// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'favorite_item_response_source_type_type.dart';
import 'snowflake_string_type.dart';
import 'favorite_item_response_source_embed_media_embed_media.dart';

part 'favorite_item_response_source.g.dart';

@JsonSerializable()
class FavoriteItemResponseSource {
  const FavoriteItemResponseSource({
    required this.type,
    required this.channelId,
    required this.messageId,
    required this.attachmentId,
    required this.embedIndex,
    required this.embedMedia,
    required this.provider,
    required this.slug,
    required this.url,
  });

  factory FavoriteItemResponseSource.fromJson(Map<String, Object?> json) =>
      _$FavoriteItemResponseSourceFromJson(json);

  @JsonKey(defaultValue: FavoriteItemResponseSourceTypeType.$unknown)
  final FavoriteItemResponseSourceTypeType type;
  @JsonKey(includeIfNull: true, name: 'channel_id')
  final SnowflakeStringType? channelId;
  @JsonKey(includeIfNull: true, name: 'message_id')
  final SnowflakeStringType? messageId;
  @JsonKey(includeIfNull: true, name: 'attachment_id')
  final SnowflakeStringType? attachmentId;
  @JsonKey(includeIfNull: true, name: 'embed_index')
  final int? embedIndex;
  @JsonKey(includeIfNull: true, name: 'embed_media')
  final FavoriteItemResponseSourceEmbedMediaEmbedMedia? embedMedia;
  @JsonKey(includeIfNull: true)
  final String? provider;
  @JsonKey(includeIfNull: true)
  final String? slug;
  @JsonKey(includeIfNull: true)
  final String? url;

  Map<String, Object?> toJson() => _$FavoriteItemResponseSourceToJson(this);
}
