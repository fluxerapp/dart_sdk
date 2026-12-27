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

  /// Always true. Polls are available to every account, bot and webhook
  @JsonKey(defaultValue: false)
  final bool enabled;

  /// Always true. Kept for older clients
  @JsonKey(name: 'experiment_enabled')
  final bool experimentEnabled;

  Map<String, Object?> toJson() => _$PollsAssignmentResponseToJson(this);
}
