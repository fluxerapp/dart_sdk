// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel_update_request_body_variant6_permission_overwrites.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChannelUpdateRequestBodyVariant6PermissionOverwrites
_$ChannelUpdateRequestBodyVariant6PermissionOverwritesFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'ChannelUpdateRequestBodyVariant6PermissionOverwrites',
  json,
  ($checkedConvert) {
    final val = ChannelUpdateRequestBodyVariant6PermissionOverwrites(
      id: $checkedConvert('id', (v) => v as SnowflakeType? ?? ''),
      type: $checkedConvert(
        'type',
        (v) => v == null
            ? ChannelUpdateRequestBodyVariant6PermissionOverwritesTypeType
                  .$unknown
            : ChannelUpdateRequestBodyVariant6PermissionOverwritesTypeType.fromJson(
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
_$ChannelUpdateRequestBodyVariant6PermissionOverwritesToJson(
  ChannelUpdateRequestBodyVariant6PermissionOverwrites instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': instance.type,
  'allow': ?instance.allow,
  'deny': ?instance.deny,
};
