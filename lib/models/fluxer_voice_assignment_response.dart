// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'fluxer_voice_assignment_response.g.dart';

@JsonSerializable()
class FluxerVoiceAssignmentResponse {
  const FluxerVoiceAssignmentResponse({
    required this.enabled,
    this.soundboard = false,
  });

  factory FluxerVoiceAssignmentResponse.fromJson(Map<String, Object?> json) =>
      _$FluxerVoiceAssignmentResponseFromJson(json);

  /// Whether the fluxer_voice experiment is on, so the client asks the gateway for stage voice states
  @JsonKey(defaultValue: false)
  final bool enabled;

  /// Whether the soundboard and join sounds are on for this user as a forced user of the fluxer_voice experiment
  final bool soundboard;

  Map<String, Object?> toJson() => _$FluxerVoiceAssignmentResponseToJson(this);
}
