// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'guild_self_assignable_role_sections_update_request_sections.dart';

part 'guild_self_assignable_role_sections_update_request.g.dart';

@JsonSerializable()
class GuildSelfAssignableRoleSectionsUpdateRequest {
  const GuildSelfAssignableRoleSectionsUpdateRequest({required this.sections});

  factory GuildSelfAssignableRoleSectionsUpdateRequest.fromJson(
    Map<String, Object?> json,
  ) => _$GuildSelfAssignableRoleSectionsUpdateRequestFromJson(json);

  /// Every section in display order (max 10). Replaces the existing sections
  @JsonKey(
    defaultValue: <GuildSelfAssignableRoleSectionsUpdateRequestSections>[],
  )
  final List<GuildSelfAssignableRoleSectionsUpdateRequestSections> sections;

  Map<String, Object?> toJson() =>
      _$GuildSelfAssignableRoleSectionsUpdateRequestToJson(this);
}
