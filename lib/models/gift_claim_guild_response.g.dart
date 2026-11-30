// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gift_claim_guild_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GiftClaimGuildResponse _$GiftClaimGuildResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('GiftClaimGuildResponse', json, ($checkedConvert) {
  final val = GiftClaimGuildResponse(
    id: $checkedConvert('id', (v) => v as SnowflakeStringType? ?? ''),
    name: $checkedConvert('name', (v) => v as String?),
    icon: $checkedConvert('icon', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$GiftClaimGuildResponseToJson(
  GiftClaimGuildResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'icon': ?instance.icon,
};
