// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorites_assignment_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FavoritesAssignmentResponse _$FavoritesAssignmentResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('FavoritesAssignmentResponse', json, ($checkedConvert) {
  final val = FavoritesAssignmentResponse(
    enabled: $checkedConvert('enabled', (v) => v as bool? ?? false),
    experimentEnabled: $checkedConvert(
      'experiment_enabled',
      (v) => v as bool? ?? false,
    ),
  );
  return val;
}, fieldKeyMap: const {'experimentEnabled': 'experiment_enabled'});

Map<String, dynamic> _$FavoritesAssignmentResponseToJson(
  FavoritesAssignmentResponse instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'experiment_enabled': instance.experimentEnabled,
};
