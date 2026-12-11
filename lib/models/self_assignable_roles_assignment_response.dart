// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'self_assignable_roles_assignment_response.g.dart';

@JsonSerializable()
class SelfAssignableRolesAssignmentResponse {
  const SelfAssignableRolesAssignmentResponse({
    required this.enabled,
    this.experimentEnabled = false,
  });

  factory SelfAssignableRolesAssignmentResponse.fromJson(
    Map<String, Object?> json,
  ) => _$SelfAssignableRolesAssignmentResponseFromJson(json);

  /// Whether this person can set up self-assignable roles outside guilds with the SELF_ASSIGNABLE_ROLES feature
  @JsonKey(defaultValue: false)
  final bool enabled;

  /// Whether self-assignable roles are on for the instance. While false, nobody can set them up, even in SELF_ASSIGNABLE_ROLES guilds
  @JsonKey(name: 'experiment_enabled')
  final bool experimentEnabled;

  Map<String, Object?> toJson() =>
      _$SelfAssignableRolesAssignmentResponseToJson(this);
}
