// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guild_self_assignable_role_section_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuildSelfAssignableRoleSectionResponse
_$GuildSelfAssignableRoleSectionResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'GuildSelfAssignableRoleSectionResponse',
      json,
      ($checkedConvert) {
        final val = GuildSelfAssignableRoleSectionResponse(
          id: $checkedConvert('id', (v) => v as SnowflakeStringType? ?? ''),
          content: $checkedConvert('content', (v) => v as String? ?? ''),
          roles: $checkedConvert(
            'roles',
            (v) =>
                (v as List<dynamic>?)
                    ?.map(
                      (e) => GuildSelfAssignableRoleResponse.fromJson(
                        e as Map<String, dynamic>,
                      ),
                    )
                    .toList() ??
                [],
          ),
          maxRoles: $checkedConvert('max_roles', (v) => (v as num?)?.toInt()),
          requiredRoleIds: $checkedConvert(
            'required_role_ids',
            (v) =>
                (v as List<dynamic>?)
                    ?.map((e) => e as SnowflakeStringType)
                    .toList() ??
                [],
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'maxRoles': 'max_roles',
        'requiredRoleIds': 'required_role_ids',
      },
    );

Map<String, dynamic> _$GuildSelfAssignableRoleSectionResponseToJson(
  GuildSelfAssignableRoleSectionResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'content': instance.content,
  'roles': instance.roles,
  'max_roles': instance.maxRoles,
  'required_role_ids': instance.requiredRoleIds,
};
