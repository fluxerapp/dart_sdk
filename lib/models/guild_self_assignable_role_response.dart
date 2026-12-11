// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_string_type.dart';

part 'guild_self_assignable_role_response.g.dart';

@JsonSerializable()
class GuildSelfAssignableRoleResponse {
  const GuildSelfAssignableRoleResponse({
    required this.id,
    required this.description,
  });

  factory GuildSelfAssignableRoleResponse.fromJson(Map<String, Object?> json) =>
      _$GuildSelfAssignableRoleResponseFromJson(json);

  /// The ID of the role
  @JsonKey(defaultValue: '')
  final SnowflakeStringType id;

  /// Plain text shown with the role. Empty when the role has none
  @JsonKey(defaultValue: '')
  final String description;

  Map<String, Object?> toJson() =>
      _$GuildSelfAssignableRoleResponseToJson(this);
}
