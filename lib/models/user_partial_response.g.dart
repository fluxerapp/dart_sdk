// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_partial_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserPartialResponse _$UserPartialResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'UserPartialResponse',
      json,
      ($checkedConvert) {
        final val = UserPartialResponse(
          id: $checkedConvert('id', (v) => v as SnowflakeStringType? ?? ''),
          username: $checkedConvert('username', (v) => v as String? ?? ''),
          discriminator: $checkedConvert(
            'discriminator',
            (v) => v as String? ?? '',
          ),
          globalName: $checkedConvert('global_name', (v) => v as String?),
          avatar: $checkedConvert('avatar', (v) => v as String?),
          avatarColor: $checkedConvert(
            'avatar_color',
            (v) => (v as num?)?.toInt(),
          ),
          flags: $checkedConvert('flags', (v) => (v as num?)?.toInt() ?? 0),
          bot: $checkedConvert('bot', (v) => v as bool?),
          system: $checkedConvert('system', (v) => v as bool?),
          mentionFlags: $checkedConvert(
            'mention_flags',
            (v) => v == null
                ? null
                : LegacyMentionReplyPreferences.fromJson((v as num).toInt()),
          ),
          mentionReplyFlags: $checkedConvert(
            'mention_reply_flags',
            (v) => v == null
                ? null
                : MentionReplyPreferences.fromJson((v as num).toInt()),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'globalName': 'global_name',
        'avatarColor': 'avatar_color',
        'mentionFlags': 'mention_flags',
        'mentionReplyFlags': 'mention_reply_flags',
      },
    );

Map<String, dynamic> _$UserPartialResponseToJson(
  UserPartialResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'discriminator': instance.discriminator,
  'global_name': instance.globalName,
  'avatar': instance.avatar,
  'avatar_color': instance.avatarColor,
  'bot': ?instance.bot,
  'system': ?instance.system,
  'flags': instance.flags,
  'mention_flags': ?instance.mentionFlags,
  'mention_reply_flags': ?instance.mentionReplyFlags,
};
