// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'guild_role_tags.dart';
import 'int32_type.dart';
import 'permissions.dart';
import 'snowflake_string_type.dart';

part 'guild_role_response.g.dart';

@JsonSerializable()
class GuildRoleResponse {
  const GuildRoleResponse({
    required this.id,
    required this.name,
    required this.color,
    required this.position,
    required this.permissions,
    required this.hoist,
    required this.mentionable,
    required this.icon,
    required this.unicodeEmoji,
    required this.managed,
    this.hoistPosition,
    this.tags,
  });

  factory GuildRoleResponse.fromJson(Map<String, Object?> json) =>
      _$GuildRoleResponseFromJson(json);

  /// The unique identifier for this role
  @JsonKey(defaultValue: '')
  final SnowflakeStringType id;

  /// The name of the role
  @JsonKey(defaultValue: '')
  final String name;

  /// The colour of the role as an integer
  @JsonKey(defaultValue: 0)
  final Int32Type color;

  /// The position of the role in the role hierarchy
  @JsonKey(defaultValue: 0)
  final Int32Type position;

  /// The position of the role in the hoisted member list
  @JsonKey(includeIfNull: false, name: 'hoist_position')
  final Int32Type? hoistPosition;

  /// The permissions bitfield for the role
  @JsonKey(defaultValue: '')
  final Permissions permissions;

  /// Whether this role is displayed separately in the member list
  @JsonKey(defaultValue: false)
  final bool hoist;

  /// Whether this role can be mentioned by anyone
  @JsonKey(defaultValue: false)
  final bool mentionable;

  /// The hash of the role icon image, or null
  @JsonKey(includeIfNull: true)
  final String? icon;

  /// The Unicode emoji used as the role icon, or null
  @JsonKey(includeIfNull: true, name: 'unicode_emoji')
  final String? unicodeEmoji;

  /// Whether this role belongs to a bot and cannot be added to members, removed from them or deleted by hand
  @JsonKey(defaultValue: false)
  final bool managed;

  /// What manages this role. Only present on managed roles
  @JsonKey(includeIfNull: false)
  final GuildRoleTags? tags;

  Map<String, Object?> toJson() => _$GuildRoleResponseToJson(this);
}
