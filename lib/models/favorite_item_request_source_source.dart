// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_type.dart';
import 'favorite_item_request_source_source_variant2_media_media.dart';

part 'favorite_item_request_source_source.g.dart';

/// What to favorite
class FavoriteItemRequestSourceSource {
  final Map<String, dynamic> _json;

  const FavoriteItemRequestSourceSource(this._json);

  factory FavoriteItemRequestSourceSource.fromJson(Map<String, dynamic> json) =>
      FavoriteItemRequestSourceSource(json);

  Map<String, dynamic> toJson() => _json;

  FavoriteItemRequestSourceSourceVariant1 toVariant1() =>
      FavoriteItemRequestSourceSourceVariant1.fromJson(_json);
  FavoriteItemRequestSourceSourceVariant2 toVariant2() =>
      FavoriteItemRequestSourceSourceVariant2.fromJson(_json);
  FavoriteItemRequestSourceSourceVariant3 toVariant3() =>
      FavoriteItemRequestSourceSourceVariant3.fromJson(_json);
  FavoriteItemRequestSourceSourceVariant4 toVariant4() =>
      FavoriteItemRequestSourceSourceVariant4.fromJson(_json);
  FavoriteItemRequestSourceSourceVariant5 toVariant5() =>
      FavoriteItemRequestSourceSourceVariant5.fromJson(_json);
}

@JsonSerializable()
class FavoriteItemRequestSourceSourceVariant1 {
  @JsonKey(defaultValue: '')
  final String type;
  @JsonKey(name: 'channel_id', defaultValue: '')
  final SnowflakeType channelId;
  @JsonKey(name: 'message_id', defaultValue: '')
  final SnowflakeType messageId;
  @JsonKey(name: 'attachment_id', defaultValue: '')
  final SnowflakeType attachmentId;

  const FavoriteItemRequestSourceSourceVariant1({
    required this.type,
    required this.channelId,
    required this.messageId,
    required this.attachmentId,
  });

  factory FavoriteItemRequestSourceSourceVariant1.fromJson(
    Map<String, dynamic> json,
  ) => _$FavoriteItemRequestSourceSourceVariant1FromJson(json);

  Map<String, dynamic> toJson() =>
      _$FavoriteItemRequestSourceSourceVariant1ToJson(this);
}

@JsonSerializable()
class FavoriteItemRequestSourceSourceVariant2 {
  @JsonKey(defaultValue: '')
  final String type;
  @JsonKey(name: 'channel_id', defaultValue: '')
  final SnowflakeType channelId;
  @JsonKey(name: 'message_id', defaultValue: '')
  final SnowflakeType messageId;
  @JsonKey(name: 'embed_index', defaultValue: 0)
  final int embedIndex;
  @JsonKey(includeIfNull: false)
  final FavoriteItemRequestSourceSourceVariant2MediaMedia? media;

  const FavoriteItemRequestSourceSourceVariant2({
    required this.type,
    required this.channelId,
    required this.messageId,
    required this.embedIndex,
    this.media,
  });

  factory FavoriteItemRequestSourceSourceVariant2.fromJson(
    Map<String, dynamic> json,
  ) => _$FavoriteItemRequestSourceSourceVariant2FromJson(json);

  Map<String, dynamic> toJson() =>
      _$FavoriteItemRequestSourceSourceVariant2ToJson(this);
}

@JsonSerializable()
class FavoriteItemRequestSourceSourceVariant3 {
  @JsonKey(defaultValue: '')
  final String type;
  @JsonKey(defaultValue: '')
  final String provider;
  @JsonKey(defaultValue: '')
  final String slug;
  @JsonKey(includeIfNull: false)
  final String? url;

  const FavoriteItemRequestSourceSourceVariant3({
    required this.type,
    required this.provider,
    required this.slug,
    this.url,
  });

  factory FavoriteItemRequestSourceSourceVariant3.fromJson(
    Map<String, dynamic> json,
  ) => _$FavoriteItemRequestSourceSourceVariant3FromJson(json);

  Map<String, dynamic> toJson() =>
      _$FavoriteItemRequestSourceSourceVariant3ToJson(this);
}

@JsonSerializable()
class FavoriteItemRequestSourceSourceVariant4 {
  @JsonKey(defaultValue: '')
  final String type;
  @JsonKey(defaultValue: '')
  final String url;

  const FavoriteItemRequestSourceSourceVariant4({
    required this.type,
    required this.url,
  });

  factory FavoriteItemRequestSourceSourceVariant4.fromJson(
    Map<String, dynamic> json,
  ) => _$FavoriteItemRequestSourceSourceVariant4FromJson(json);

  Map<String, dynamic> toJson() =>
      _$FavoriteItemRequestSourceSourceVariant4ToJson(this);
}

@JsonSerializable()
class FavoriteItemRequestSourceSourceVariant5 {
  @JsonKey(defaultValue: '')
  final String type;
  @JsonKey(name: 'channel_id', defaultValue: '')
  final SnowflakeType channelId;
  @JsonKey(name: 'message_id', defaultValue: '')
  final SnowflakeType messageId;

  const FavoriteItemRequestSourceSourceVariant5({
    required this.type,
    required this.channelId,
    required this.messageId,
  });

  factory FavoriteItemRequestSourceSourceVariant5.fromJson(
    Map<String, dynamic> json,
  ) => _$FavoriteItemRequestSourceSourceVariant5FromJson(json);

  Map<String, dynamic> toJson() =>
      _$FavoriteItemRequestSourceSourceVariant5ToJson(this);
}
