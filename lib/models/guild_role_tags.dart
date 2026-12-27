// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_string_type.dart';

part 'guild_role_tags.g.dart';

@JsonSerializable()
class GuildRoleTags {
  const GuildRoleTags({this.botId});

  factory GuildRoleTags.fromJson(Map<String, Object?> json) =>
      _$GuildRoleTagsFromJson(json);

  /// The ID of the bot this role belongs to
  @JsonKey(includeIfNull: false, name: 'bot_id')
  final SnowflakeStringType? botId;

  Map<String, Object?> toJson() => _$GuildRoleTagsToJson(this);
}
