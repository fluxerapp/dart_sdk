// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_type.dart';

part 'stream_preview_upload_body_schema.g.dart';

@JsonSerializable()
class StreamPreviewUploadBodySchema {
  const StreamPreviewUploadBodySchema({
    required this.channelId,
    required this.thumbnail,
    this.contentType,
  });

  factory StreamPreviewUploadBodySchema.fromJson(Map<String, Object?> json) =>
      _$StreamPreviewUploadBodySchemaFromJson(json);

  /// The ID of the channel where the stream is active
  @JsonKey(name: 'channel_id', defaultValue: '')
  final SnowflakeType channelId;

  /// Base64-encoded thumbnail image or sealed thumbnail
  @JsonKey(defaultValue: '')
  final String thumbnail;

  /// MIME type of the thumbnail: image/jpeg, or application/vnd.fluxer.stream-preview for a thumbnail sealed with the call group keys of an end-to-end encrypted stream
  @JsonKey(includeIfNull: false, name: 'content_type')
  final String? contentType;

  Map<String, Object?> toJson() => _$StreamPreviewUploadBodySchemaToJson(this);
}
