// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guild_self_assignable_role_sections_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuildSelfAssignableRoleSectionsUpdateRequest
_$GuildSelfAssignableRoleSectionsUpdateRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('GuildSelfAssignableRoleSectionsUpdateRequest', json, (
  $checkedConvert,
) {
  final val = GuildSelfAssignableRoleSectionsUpdateRequest(
    sections: $checkedConvert(
      'sections',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) =>
                    GuildSelfAssignableRoleSectionsUpdateRequestSections.fromJson(
                      e as Map<String, dynamic>,
                    ),
              )
              .toList() ??
          [],
    ),
  );
  return val;
});

Map<String, dynamic> _$GuildSelfAssignableRoleSectionsUpdateRequestToJson(
  GuildSelfAssignableRoleSectionsUpdateRequest instance,
) => <String, dynamic>{'sections': instance.sections};
