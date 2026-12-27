// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_state_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoiceStateResponse _$VoiceStateResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'VoiceStateResponse',
      json,
      ($checkedConvert) {
        final val = VoiceStateResponse(
          guildId: $checkedConvert(
            'guild_id',
            (v) => v as SnowflakeStringType?,
          ),
          channelId: $checkedConvert(
            'channel_id',
            (v) => v as SnowflakeStringType?,
          ),
          userId: $checkedConvert(
            'user_id',
            (v) => v as SnowflakeStringType? ?? '',
          ),
          mute: $checkedConvert('mute', (v) => v as bool? ?? false),
          deaf: $checkedConvert('deaf', (v) => v as bool? ?? false),
          selfMute: $checkedConvert('self_mute', (v) => v as bool? ?? false),
          selfDeaf: $checkedConvert('self_deaf', (v) => v as bool? ?? false),
          connectionId: $checkedConvert('connection_id', (v) => v as String?),
          sessionId: $checkedConvert('session_id', (v) => v as String?),
          member: $checkedConvert(
            'member',
            (v) => v == null
                ? null
                : GuildMemberResponse.fromJson(v as Map<String, dynamic>),
          ),
          suppress: $checkedConvert('suppress', (v) => v as bool?),
          requestToSpeakTimestamp: $checkedConvert(
            'request_to_speak_timestamp',
            (v) => v == null ? null : DateTime.parse(v as String),
          ),
          selfVideo: $checkedConvert('self_video', (v) => v as bool?),
          selfStream: $checkedConvert('self_stream', (v) => v as bool?),
          isMobile: $checkedConvert('is_mobile', (v) => v as bool?),
          viewerStreamKeys: $checkedConvert(
            'viewer_stream_keys',
            (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
          ),
          version: $checkedConvert('version', (v) => (v as num?)?.toInt()),
          p2p: $checkedConvert('p2p', (v) => v as bool?),
          e2eeCapable: $checkedConvert('e2ee_capable', (v) => v as bool?),
          fluxerVoice: $checkedConvert('fluxer_voice', (v) => v as bool?),
        );
        return val;
      },
      fieldKeyMap: const {
        'guildId': 'guild_id',
        'channelId': 'channel_id',
        'userId': 'user_id',
        'selfMute': 'self_mute',
        'selfDeaf': 'self_deaf',
        'connectionId': 'connection_id',
        'sessionId': 'session_id',
        'requestToSpeakTimestamp': 'request_to_speak_timestamp',
        'selfVideo': 'self_video',
        'selfStream': 'self_stream',
        'isMobile': 'is_mobile',
        'viewerStreamKeys': 'viewer_stream_keys',
        'e2eeCapable': 'e2ee_capable',
        'fluxerVoice': 'fluxer_voice',
      },
    );

Map<String, dynamic> _$VoiceStateResponseToJson(VoiceStateResponse instance) =>
    <String, dynamic>{
      'guild_id': instance.guildId,
      'channel_id': instance.channelId,
      'user_id': instance.userId,
      'connection_id': ?instance.connectionId,
      'session_id': ?instance.sessionId,
      'member': ?instance.member,
      'mute': instance.mute,
      'deaf': instance.deaf,
      'self_mute': instance.selfMute,
      'self_deaf': instance.selfDeaf,
      'suppress': ?instance.suppress,
      'request_to_speak_timestamp': ?instance.requestToSpeakTimestamp
          ?.toIso8601String(),
      'self_video': ?instance.selfVideo,
      'self_stream': ?instance.selfStream,
      'is_mobile': ?instance.isMobile,
      'viewer_stream_keys': ?instance.viewerStreamKeys,
      'version': ?instance.version,
      'p2p': ?instance.p2p,
      'e2ee_capable': ?instance.e2eeCapable,
      'fluxer_voice': ?instance.fluxerVoice,
    };
