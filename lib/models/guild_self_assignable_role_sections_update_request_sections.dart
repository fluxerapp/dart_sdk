// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_type.dart';
import 'guild_self_assignable_role_sections_update_request_sections_roles.dart';

part 'guild_self_assignable_role_sections_update_request_sections.g.dart';

@JsonSerializable()
class GuildSelfAssignableRoleSectionsUpdateRequestSections {
  const GuildSelfAssignableRoleSectionsUpdateRequestSections({
    required this.roles,
    this.content = '',
    this.id,
    this.maxRoles,
    this.requiredRoleIds,
  });

  factory GuildSelfAssignableRoleSectionsUpdateRequestSections.fromJson(
    Map<String, Object?> json,
  ) => _$GuildSelfAssignableRoleSectionsUpdateRequestSectionsFromJson(json);

  /// The ID of an existing section to keep. Leave it out to add a new section
  @JsonKey(includeIfNull: false)
  final SnowflakeType? id;

  /// Markdown text shown above the roles (0-1000 characters)
  final String content;

  /// The roles members can add and remove on themselves, in display order (1-25)
  @JsonKey(
    defaultValue: <GuildSelfAssignableRoleSectionsUpdateRequestSectionsRoles>[],
  )
  final List<GuildSelfAssignableRoleSectionsUpdateRequestSectionsRoles> roles;

  /// The most roles a member can choose from this section (1-25). With 1, choosing another role swaps it for the one they have. Leave it out or null for no limit
  @JsonKey(includeIfNull: false, name: 'max_roles')
  final int? maxRoles;

  /// IDs of roles a member needs one of to add or remove this section's roles (at most 25). Leave it out or empty to open the section to everyone
  @JsonKey(includeIfNull: false, name: 'required_role_ids')
  final List<SnowflakeType>? requiredRoleIds;

  Map<String, Object?> toJson() =>
      _$GuildSelfAssignableRoleSectionsUpdateRequestSectionsToJson(this);
}
