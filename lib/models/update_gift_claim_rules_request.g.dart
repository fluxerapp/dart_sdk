// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_gift_claim_rules_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateGiftClaimRulesRequest _$UpdateGiftClaimRulesRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'UpdateGiftClaimRulesRequest',
  json,
  ($checkedConvert) {
    final val = UpdateGiftClaimRulesRequest._(
      recipientUserIdValue: $checkedConvert(
        'recipient_user_id',
        (v) => v as SnowflakeType?,
      ),
      guildIdValue: $checkedConvert('guild_id', (v) => v as SnowflakeType?),
      nonPremiumOnlyValue: $checkedConvert(
        'non_premium_only',
        (v) => v as bool?,
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'recipientUserIdValue': 'recipient_user_id',
    'guildIdValue': 'guild_id',
    'nonPremiumOnlyValue': 'non_premium_only',
  },
);

Map<String, dynamic> _$UpdateGiftClaimRulesRequestToJson(
  UpdateGiftClaimRulesRequest instance,
) => <String, dynamic>{
  'recipient_user_id': ?instance.recipientUserIdValue,
  'guild_id': ?instance.guildIdValue,
  'non_premium_only': ?instance.nonPremiumOnlyValue,
};
