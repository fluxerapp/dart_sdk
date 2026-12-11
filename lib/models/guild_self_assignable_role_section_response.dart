// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'guild_self_assignable_role_response.dart';
import 'snowflake_string_type.dart';

part 'guild_self_assignable_role_section_response.g.dart';

@JsonSerializable()
class GuildSelfAssignableRoleSectionResponse {
  const GuildSelfAssignableRoleSectionResponse({
    required this.id,
    required this.content,
    required this.roles,
    required this.maxRoles,
    required this.requiredRoleIds,
  });

  factory GuildSelfAssignableRoleSectionResponse.fromJson(
    Map<String, Object?> json,
  ) => _$GuildSelfAssignableRoleSectionResponseFromJson(json);

  /// The unique identifier for this section
  @JsonKey(defaultValue: '')
  final SnowflakeStringType id;

  /// Markdown text shown above the roles. Empty when the section has no text
  @JsonKey(defaultValue: '')
  final String content;

  /// The roles members can add and remove on themselves, in display order
  @JsonKey(defaultValue: <GuildSelfAssignableRoleResponse>[])
  final List<GuildSelfAssignableRoleResponse> roles;

  /// The most roles a member can choose from this section, or null for no limit. With 1, choosing another role swaps it for the one they have
  @JsonKey(includeIfNull: true, name: 'max_roles')
  final int? maxRoles;

  /// IDs of roles a member needs one of to add or remove this section's roles. Empty when everyone can. May include a deleted role
  @JsonKey(name: 'required_role_ids', defaultValue: <String>[])
  final List<SnowflakeStringType> requiredRoleIds;

  Map<String, Object?> toJson() =>
      _$GuildSelfAssignableRoleSectionResponseToJson(this);
}
