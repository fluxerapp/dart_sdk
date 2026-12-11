// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'polls_assignment_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PollsAssignmentResponse _$PollsAssignmentResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PollsAssignmentResponse', json, ($checkedConvert) {
  final val = PollsAssignmentResponse(
    enabled: $checkedConvert('enabled', (v) => v as bool? ?? false),
    experimentEnabled: $checkedConvert(
      'experiment_enabled',
      (v) => v as bool? ?? false,
    ),
  );
  return val;
}, fieldKeyMap: const {'experimentEnabled': 'experiment_enabled'});

Map<String, dynamic> _$PollsAssignmentResponseToJson(
  PollsAssignmentResponse instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'experiment_enabled': instance.experimentEnabled,
};
