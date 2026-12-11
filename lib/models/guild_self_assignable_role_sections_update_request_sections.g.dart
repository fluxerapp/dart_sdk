// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guild_self_assignable_role_sections_update_request_sections.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuildSelfAssignableRoleSectionsUpdateRequestSections
_$GuildSelfAssignableRoleSectionsUpdateRequestSectionsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'GuildSelfAssignableRoleSectionsUpdateRequestSections',
  json,
  ($checkedConvert) {
    final val = GuildSelfAssignableRoleSectionsUpdateRequestSections(
      roles: $checkedConvert(
        'roles',
        (v) =>
            (v as List<dynamic>?)
                ?.map(
                  (e) =>
                      GuildSelfAssignableRoleSectionsUpdateRequestSectionsRoles.fromJson(
                        e as Map<String, dynamic>,
                      ),
                )
                .toList() ??
            [],
      ),
      content: $checkedConvert('content', (v) => v as String? ?? ''),
      id: $checkedConvert('id', (v) => v as SnowflakeType?),
      maxRoles: $checkedConvert('max_roles', (v) => (v as num?)?.toInt()),
      requiredRoleIds: $checkedConvert(
        'required_role_ids',
        (v) => (v as List<dynamic>?)?.map((e) => e as SnowflakeType).toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'maxRoles': 'max_roles',
    'requiredRoleIds': 'required_role_ids',
  },
);

Map<String, dynamic>
_$GuildSelfAssignableRoleSectionsUpdateRequestSectionsToJson(
  GuildSelfAssignableRoleSectionsUpdateRequestSections instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'content': instance.content,
  'roles': instance.roles,
  'max_roles': ?instance.maxRoles,
  'required_role_ids': ?instance.requiredRoleIds,
};
