// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guild_self_assignable_role_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuildSelfAssignableRoleResponse _$GuildSelfAssignableRoleResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('GuildSelfAssignableRoleResponse', json, ($checkedConvert) {
  final val = GuildSelfAssignableRoleResponse(
    id: $checkedConvert('id', (v) => v as SnowflakeStringType? ?? ''),
    description: $checkedConvert('description', (v) => v as String? ?? ''),
  );
  return val;
});

Map<String, dynamic> _$GuildSelfAssignableRoleResponseToJson(
  GuildSelfAssignableRoleResponse instance,
) => <String, dynamic>{'id': instance.id, 'description': instance.description};
