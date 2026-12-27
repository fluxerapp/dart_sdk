// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guild_soundboard_sound_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuildSoundboardSoundListResponse _$GuildSoundboardSoundListResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('GuildSoundboardSoundListResponse', json, (
  $checkedConvert,
) {
  final val = GuildSoundboardSoundListResponse(
    items: $checkedConvert(
      'items',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) =>
                    SoundboardSoundResponse.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
    ),
  );
  return val;
});

Map<String, dynamic> _$GuildSoundboardSoundListResponseToJson(
  GuildSoundboardSoundListResponse instance,
) => <String, dynamic>{'items': instance.items};
