// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_string_type.dart';

part 'saved_message_item_response_origin_guild.g.dart';

@JsonSerializable()
class SavedMessageItemResponseOriginGuild {
  const SavedMessageItemResponseOriginGuild({
    required this.id,
    required this.name,
    required this.icon,
  });

  factory SavedMessageItemResponseOriginGuild.fromJson(
    Map<String, Object?> json,
  ) => _$SavedMessageItemResponseOriginGuildFromJson(json);

  @JsonKey(defaultValue: '')
  final SnowflakeStringType id;
  @JsonKey(defaultValue: '')
  final String name;
  @JsonKey(includeIfNull: true)
  final String? icon;

  Map<String, Object?> toJson() =>
      _$SavedMessageItemResponseOriginGuildToJson(this);
}
