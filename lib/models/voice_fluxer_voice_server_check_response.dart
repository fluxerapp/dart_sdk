// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'voice_fluxer_voice_server_check_status.dart';

part 'voice_fluxer_voice_server_check_response.g.dart';

@JsonSerializable()
class VoiceFluxerVoiceServerCheckResponse {
  const VoiceFluxerVoiceServerCheckResponse({required this.status});

  factory VoiceFluxerVoiceServerCheckResponse.fromJson(
    Map<String, Object?> json,
  ) => _$VoiceFluxerVoiceServerCheckResponseFromJson(json);

  @JsonKey(defaultValue: VoiceFluxerVoiceServerCheckStatus.$unknown)
  final VoiceFluxerVoiceServerCheckStatus status;

  Map<String, Object?> toJson() =>
      _$VoiceFluxerVoiceServerCheckResponseToJson(this);
}
