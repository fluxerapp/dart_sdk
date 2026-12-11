// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'polls_assignment_response.g.dart';

@JsonSerializable()
class PollsAssignmentResponse {
  const PollsAssignmentResponse({
    required this.enabled,
    this.experimentEnabled = false,
  });

  factory PollsAssignmentResponse.fromJson(Map<String, Object?> json) =>
      _$PollsAssignmentResponseFromJson(json);

  /// Whether this person can create polls outside guilds with the POLLS feature
  @JsonKey(defaultValue: false)
  final bool enabled;

  /// Whether polls are on for the instance. While false, nobody can create polls, even in POLLS guilds
  @JsonKey(name: 'experiment_enabled')
  final bool experimentEnabled;

  Map<String, Object?> toJson() => _$PollsAssignmentResponseToJson(this);
}
