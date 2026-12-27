// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_guild_settings_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserGuildSettingsResponse _$UserGuildSettingsResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'UserGuildSettingsResponse',
  json,
  ($checkedConvert) {
    final val = UserGuildSettingsResponse(
      guildId: $checkedConvert('guild_id', (v) => v as SnowflakeStringType?),
      messageNotifications: $checkedConvert(
        'message_notifications',
        (v) => v == null
            ? UserNotificationSettings.$unknown
            : UserNotificationSettings.fromJson((v as num).toInt()),
      ),
      muted: $checkedConvert('muted', (v) => v as bool? ?? false),
      muteConfig: $checkedConvert(
        'mute_config',
        (v) => v == null
            ? null
            : UserGuildSettingsResponseMuteConfig.fromJson(
                v as Map<String, dynamic>,
              ),
      ),
      mobilePush: $checkedConvert('mobile_push', (v) => v as bool? ?? false),
      suppressEveryone: $checkedConvert(
        'suppress_everyone',
        (v) => v as bool? ?? false,
      ),
      suppressRoles: $checkedConvert(
        'suppress_roles',
        (v) => v as bool? ?? false,
      ),
      hideMutedChannels: $checkedConvert(
        'hide_muted_channels',
        (v) => v as bool? ?? false,
      ),
      channelOverrides: $checkedConvert(
        'channel_overrides',
        (v) => (v as Map<String, dynamic>?)?.map(
          (k, e) =>
              MapEntry(k, ChannelOverrides.fromJson(e as Map<String, dynamic>)),
        ),
      ),
      version: $checkedConvert('version', (v) => (v as num?)?.toInt() ?? 0),
      unreadBadges: $checkedConvert(
        'unread_badges',
        (v) => v == null
            ? null
            : UserNotificationSettings.fromJson((v as num).toInt()),
      ),
      joinSound: $checkedConvert(
        'join_sound',
        (v) => v == null ? null : JoinSound.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'guildId': 'guild_id',
    'messageNotifications': 'message_notifications',
    'muteConfig': 'mute_config',
    'mobilePush': 'mobile_push',
    'suppressEveryone': 'suppress_everyone',
    'suppressRoles': 'suppress_roles',
    'hideMutedChannels': 'hide_muted_channels',
    'channelOverrides': 'channel_overrides',
    'unreadBadges': 'unread_badges',
    'joinSound': 'join_sound',
  },
);

Map<String, dynamic> _$UserGuildSettingsResponseToJson(
  UserGuildSettingsResponse instance,
) => <String, dynamic>{
  'guild_id': instance.guildId,
  'message_notifications': instance.messageNotifications,
  'muted': instance.muted,
  'mute_config': instance.muteConfig,
  'mobile_push': instance.mobilePush,
  'suppress_everyone': instance.suppressEveryone,
  'suppress_roles': instance.suppressRoles,
  'hide_muted_channels': instance.hideMutedChannels,
  'channel_overrides': instance.channelOverrides,
  'unread_badges': ?instance.unreadBadges,
  'join_sound': ?instance.joinSound,
  'version': instance.version,
};
