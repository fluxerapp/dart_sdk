// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'guild_member_response.dart';
import 'int32_type.dart';
import 'snowflake_string_type.dart';

part 'voice_state_response.g.dart';

@JsonSerializable()
class VoiceStateResponse {
  const VoiceStateResponse({
    required this.guildId,
    required this.channelId,
    required this.userId,
    required this.mute,
    required this.deaf,
    required this.selfMute,
    required this.selfDeaf,
    this.connectionId,
    this.sessionId,
    this.member,
    this.suppress,
    this.requestToSpeakTimestamp,
    this.selfVideo,
    this.selfStream,
    this.isMobile,
    this.viewerStreamKeys,
    this.version,
    this.p2p,
    this.e2eeCapable,
    this.fluxerVoice,
  });

  factory VoiceStateResponse.fromJson(Map<String, Object?> json) =>
      _$VoiceStateResponseFromJson(json);

  /// The guild ID this voice state is for, null if in a DM call
  @JsonKey(includeIfNull: true, name: 'guild_id')
  final SnowflakeStringType? guildId;

  /// The channel ID the user is connected to, null if disconnected
  @JsonKey(includeIfNull: true, name: 'channel_id')
  final SnowflakeStringType? channelId;

  /// The user ID this voice state is for
  @JsonKey(name: 'user_id', defaultValue: '')
  final SnowflakeStringType userId;

  /// The unique connection identifier
  @JsonKey(includeIfNull: false, name: 'connection_id')
  final String? connectionId;

  /// The session ID for this voice state
  @JsonKey(includeIfNull: false, name: 'session_id')
  final String? sessionId;

  /// The guild member data, if in a guild voice channel
  @JsonKey(includeIfNull: false)
  final GuildMemberResponse? member;

  /// Whether the user is server muted
  @JsonKey(defaultValue: false)
  final bool mute;

  /// Whether the user is server deafened
  @JsonKey(defaultValue: false)
  final bool deaf;

  /// Whether the user has muted themselves
  @JsonKey(name: 'self_mute', defaultValue: false)
  final bool selfMute;

  /// Whether the user has deafened themselves
  @JsonKey(name: 'self_deaf', defaultValue: false)
  final bool selfDeaf;

  /// Whether the user is prevented from speaking by channel permissions. In a stage channel it marks a member of the audience
  @JsonKey(includeIfNull: false)
  final bool? suppress;

  /// When the user asked to speak in a stage channel, or null
  @JsonKey(includeIfNull: false, name: 'request_to_speak_timestamp')
  final DateTime? requestToSpeakTimestamp;

  /// Whether the user has their camera enabled
  @JsonKey(includeIfNull: false, name: 'self_video')
  final bool? selfVideo;

  /// Whether the user is streaming
  @JsonKey(includeIfNull: false, name: 'self_stream')
  final bool? selfStream;

  /// Whether the user is connected from a mobile device
  @JsonKey(includeIfNull: false, name: 'is_mobile')
  final bool? isMobile;

  /// The stream keys the user is currently viewing
  @JsonKey(includeIfNull: false, name: 'viewer_stream_keys')
  final List<String>? viewerStreamKeys;

  /// The voice state version for ordering updates
  @JsonKey(includeIfNull: false)
  final Int32Type? version;

  /// Whether this connection exchanges media peer-to-peer. A channel or call is peer-to-peer iff it has at least one voice state and every voice state in it has p2p=true.
  @JsonKey(includeIfNull: false)
  final bool? p2p;

  /// Whether the client that produced this voice state advertised E2EE support in IDENTIFY. A channel is end-to-end encrypted iff every connected voice state in it has e2ee_capable=true.
  @JsonKey(includeIfNull: false, name: 'e2ee_capable')
  final bool? e2eeCapable;

  /// Whether this connection runs on Fluxer's new voice system. The key appears only on voice states in rooms that run on it.
  @JsonKey(includeIfNull: false, name: 'fluxer_voice')
  final bool? fluxerVoice;

  Map<String, Object?> toJson() => _$VoiceStateResponseToJson(this);
}
