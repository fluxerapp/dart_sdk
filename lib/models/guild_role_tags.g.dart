// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guild_role_tags.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuildRoleTags _$GuildRoleTagsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('GuildRoleTags', json, ($checkedConvert) {
      final val = GuildRoleTags(
        botId: $checkedConvert('bot_id', (v) => v as SnowflakeStringType?),
      );
      return val;
    }, fieldKeyMap: const {'botId': 'bot_id'});

Map<String, dynamic> _$GuildRoleTagsToJson(GuildRoleTags instance) =>
    <String, dynamic>{'bot_id': ?instance.botId};
