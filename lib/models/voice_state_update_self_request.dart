// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'json_nullable.dart';

import 'snowflake_type.dart';

part 'voice_state_update_self_request.g.dart';

@JsonSerializable(constructor: '_')
class VoiceStateUpdateSelfRequest {
  VoiceStateUpdateSelfRequest({
    required this.channelId,
    this.suppress,
    JsonNullable<DateTime> requestToSpeakTimestamp =
        const JsonNullable<DateTime>.undefined(),
  }) : requestToSpeakTimestamp = requestToSpeakTimestamp,
       requestToSpeakTimestampValue = requestToSpeakTimestamp.value,
       _requestToSpeakTimestampPresent = requestToSpeakTimestamp.isPresent;

  const VoiceStateUpdateSelfRequest._({
    required this.channelId,
    this.suppress,
    this.requestToSpeakTimestampValue,
  }) : requestToSpeakTimestamp = const JsonNullable<DateTime>.undefined(),
       _requestToSpeakTimestampPresent = false;
  factory VoiceStateUpdateSelfRequest.patch(Map<String, Object?> json) =>
      VoiceStateUpdateSelfRequest.fromJson(json);

  factory VoiceStateUpdateSelfRequest.fromJson(Map<String, Object?> json) {
    final value = _$VoiceStateUpdateSelfRequestFromJson(json);
    return VoiceStateUpdateSelfRequest(
      channelId: value.channelId,
      suppress: value.suppress,
      requestToSpeakTimestamp: json.containsKey('request_to_speak_timestamp')
          ? JsonNullable<DateTime>.of(value.requestToSpeakTimestampValue)
          : const JsonNullable<DateTime>.undefined(),
    );
  }

  /// The ID of the stage channel the user is in
  @JsonKey(name: 'channel_id', defaultValue: '')
  final SnowflakeType channelId;

  /// Whether the user is in the audience. Setting false needs MUTE_MEMBERS or MODERATE_STAGE
  @JsonKey(includeIfNull: false)
  final bool? suppress;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<DateTime> requestToSpeakTimestamp;
  @JsonKey(includeIfNull: false, name: 'request_to_speak_timestamp')
  final DateTime? requestToSpeakTimestampValue;
  final bool _requestToSpeakTimestampPresent;

  Map<String, Object?> toJson() {
    final json = _$VoiceStateUpdateSelfRequestToJson(this);
    if (_requestToSpeakTimestampPresent) {
      json.putIfAbsent(
        'request_to_speak_timestamp',
        () => requestToSpeakTimestampValue,
      );
    }
    return json;
  }
}
