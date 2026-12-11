// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_type.dart';

part 'guild_self_assignable_role_sections_update_request_sections_roles.g.dart';

@JsonSerializable()
class GuildSelfAssignableRoleSectionsUpdateRequestSectionsRoles {
  const GuildSelfAssignableRoleSectionsUpdateRequestSectionsRoles({
    required this.id,
    this.description = '',
  });

  factory GuildSelfAssignableRoleSectionsUpdateRequestSectionsRoles.fromJson(
    Map<String, Object?> json,
  ) =>
      _$GuildSelfAssignableRoleSectionsUpdateRequestSectionsRolesFromJson(json);

  /// The ID of the role
  @JsonKey(defaultValue: '')
  final SnowflakeType id;

  /// Plain text shown with the role when members choose it (0-100 characters)
  final String description;

  Map<String, Object?> toJson() =>
      _$GuildSelfAssignableRoleSectionsUpdateRequestSectionsRolesToJson(this);
}
