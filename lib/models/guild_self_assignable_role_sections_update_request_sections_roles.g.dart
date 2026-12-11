// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guild_self_assignable_role_sections_update_request_sections_roles.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuildSelfAssignableRoleSectionsUpdateRequestSectionsRoles
_$GuildSelfAssignableRoleSectionsUpdateRequestSectionsRolesFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'GuildSelfAssignableRoleSectionsUpdateRequestSectionsRoles',
  json,
  ($checkedConvert) {
    final val = GuildSelfAssignableRoleSectionsUpdateRequestSectionsRoles(
      id: $checkedConvert('id', (v) => v as SnowflakeType? ?? ''),
      description: $checkedConvert('description', (v) => v as String? ?? ''),
    );
    return val;
  },
);

Map<String, dynamic>
_$GuildSelfAssignableRoleSectionsUpdateRequestSectionsRolesToJson(
  GuildSelfAssignableRoleSectionsUpdateRequestSectionsRoles instance,
) => <String, dynamic>{'id': instance.id, 'description': instance.description};
