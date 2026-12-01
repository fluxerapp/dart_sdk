// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guild_stage_voice_channel_create_request_permission_overwrites.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuildStageVoiceChannelCreateRequestPermissionOverwrites
_$GuildStageVoiceChannelCreateRequestPermissionOverwritesFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'GuildStageVoiceChannelCreateRequestPermissionOverwrites',
  json,
  ($checkedConvert) {
    final val = GuildStageVoiceChannelCreateRequestPermissionOverwrites(
      id: $checkedConvert('id', (v) => v as SnowflakeType? ?? ''),
      type: $checkedConvert(
        'type',
        (v) => v == null
            ? GuildStageVoiceChannelCreateRequestPermissionOverwritesTypeType
                  .$unknown
            : GuildStageVoiceChannelCreateRequestPermissionOverwritesTypeType.fromJson(
                (v as num).toInt(),
              ),
      ),
      allow: $checkedConvert('allow', (v) => v as UnsignedInt64Type?),
      deny: $checkedConvert('deny', (v) => v as UnsignedInt64Type?),
    );
    return val;
  },
);

Map<String, dynamic>
_$GuildStageVoiceChannelCreateRequestPermissionOverwritesToJson(
  GuildStageVoiceChannelCreateRequestPermissionOverwrites instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': instance.type,
  'allow': ?instance.allow,
  'deny': ?instance.deny,
};
