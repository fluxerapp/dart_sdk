// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_type.dart';

part 'voice_state_update_user_request.g.dart';

@JsonSerializable()
class VoiceStateUpdateUserRequest {
  const VoiceStateUpdateUserRequest({required this.channelId, this.suppress});

  factory VoiceStateUpdateUserRequest.fromJson(Map<String, Object?> json) =>
      _$VoiceStateUpdateUserRequestFromJson(json);

  /// The ID of the stage channel the user is in
  @JsonKey(name: 'channel_id', defaultValue: '')
  final SnowflakeType channelId;

  /// False invites the user to speak, or makes a bot a speaker. True moves the user to the audience
  @JsonKey(includeIfNull: false)
  final bool? suppress;

  Map<String, Object?> toJson() => _$VoiceStateUpdateUserRequestToJson(this);
}
