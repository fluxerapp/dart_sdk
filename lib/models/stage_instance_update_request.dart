// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'stage_instance_privacy_level_schema_input.dart';

part 'stage_instance_update_request.g.dart';

@JsonSerializable()
class StageInstanceUpdateRequest {
  const StageInstanceUpdateRequest({this.topic, this.privacyLevel});

  factory StageInstanceUpdateRequest.fromJson(Map<String, Object?> json) =>
      _$StageInstanceUpdateRequestFromJson(json);

  /// The topic of the stage (1-120 characters)
  @JsonKey(includeIfNull: false)
  final String? topic;

  /// Who can see the stage. Only GUILD_ONLY (2) is supported
  @JsonKey(includeIfNull: false, name: 'privacy_level')
  final StageInstancePrivacyLevelSchemaInput? privacyLevel;

  Map<String, Object?> toJson() => _$StageInstanceUpdateRequestToJson(this);
}
