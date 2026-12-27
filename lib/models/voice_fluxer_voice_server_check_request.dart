// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'voice_fluxer_voice_server_check_request.g.dart';

@JsonSerializable()
class VoiceFluxerVoiceServerCheckRequest {
  const VoiceFluxerVoiceServerCheckRequest({
    required this.connectionId,
    required this.endpoint,
  });

  factory VoiceFluxerVoiceServerCheckRequest.fromJson(
    Map<String, Object?> json,
  ) => _$VoiceFluxerVoiceServerCheckRequestFromJson(json);

  /// The voice connection whose server is checked, as given in its join grant. It must come from a Fluxer voice server grant given to the caller
  @JsonKey(name: 'connection_id', defaultValue: '')
  final String connectionId;

  /// The voice server endpoint the connection or one of its Go Live stream connections is resuming to. It must be the server the connection was placed on or last joined, or a server it was given a stream connection on
  @JsonKey(defaultValue: '')
  final String endpoint;

  Map<String, Object?> toJson() =>
      _$VoiceFluxerVoiceServerCheckRequestToJson(this);
}
