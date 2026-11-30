// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gift_claim_rules_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GiftClaimRulesResponse _$GiftClaimRulesResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('GiftClaimRulesResponse', json, ($checkedConvert) {
  final val = GiftClaimRulesResponse(
    recipient: $checkedConvert(
      'recipient',
      (v) => v == null
          ? null
          : UserPartialResponse.fromJson(v as Map<String, dynamic>),
    ),
    guild: $checkedConvert(
      'guild',
      (v) => v == null
          ? null
          : GiftClaimGuildResponse.fromJson(v as Map<String, dynamic>),
    ),
    nonPremiumOnly: $checkedConvert(
      'non_premium_only',
      (v) => v as bool? ?? false,
    ),
  );
  return val;
}, fieldKeyMap: const {'nonPremiumOnly': 'non_premium_only'});

Map<String, dynamic> _$GiftClaimRulesResponseToJson(
  GiftClaimRulesResponse instance,
) => <String, dynamic>{
  'recipient': instance.recipient,
  'guild': instance.guild,
  'non_premium_only': instance.nonPremiumOnly,
};
