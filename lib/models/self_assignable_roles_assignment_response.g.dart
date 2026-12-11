// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'self_assignable_roles_assignment_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SelfAssignableRolesAssignmentResponse
_$SelfAssignableRolesAssignmentResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SelfAssignableRolesAssignmentResponse', json, (
      $checkedConvert,
    ) {
      final val = SelfAssignableRolesAssignmentResponse(
        enabled: $checkedConvert('enabled', (v) => v as bool? ?? false),
        experimentEnabled: $checkedConvert(
          'experiment_enabled',
          (v) => v as bool? ?? false,
        ),
      );
      return val;
    }, fieldKeyMap: const {'experimentEnabled': 'experiment_enabled'});

Map<String, dynamic> _$SelfAssignableRolesAssignmentResponseToJson(
  SelfAssignableRolesAssignmentResponse instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'experiment_enabled': instance.experimentEnabled,
};
