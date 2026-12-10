// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_gift_links_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateGiftLinksRequest _$CreateGiftLinksRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'CreateGiftLinksRequest',
  json,
  ($checkedConvert) {
    final val = CreateGiftLinksRequest._(
      durationType: $checkedConvert(
        'duration_type',
        (v) =>
            v == null ? null : GiftCodeDurationTypeSchema.fromJson(v as String),
      ),
      durationQuantity: $checkedConvert(
        'duration_quantity',
        (v) => (v as num?)?.toInt(),
      ),
      codes: $checkedConvert(
        'codes',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
      ),
      count: $checkedConvert('count', (v) => (v as num?)?.toInt()),
      recipientUserIdValue: $checkedConvert(
        'recipient_user_id',
        (v) => v as SnowflakeType?,
      ),
      guildIdValue: $checkedConvert('guild_id', (v) => v as SnowflakeType?),
      nonPremiumOnlyValue: $checkedConvert(
        'non_premium_only',
        (v) => v as bool?,
      ),
      expiresInValue: $checkedConvert(
        'expires_in',
        (v) => v == null ? null : GiftLinkExpiresInSchema.fromJson(v as num),
      ),
      idempotencyKey: $checkedConvert('idempotency_key', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'durationType': 'duration_type',
    'durationQuantity': 'duration_quantity',
    'recipientUserIdValue': 'recipient_user_id',
    'guildIdValue': 'guild_id',
    'nonPremiumOnlyValue': 'non_premium_only',
    'expiresInValue': 'expires_in',
    'idempotencyKey': 'idempotency_key',
  },
);

Map<String, dynamic> _$CreateGiftLinksRequestToJson(
  CreateGiftLinksRequest instance,
) => <String, dynamic>{
  'duration_type': ?instance.durationType,
  'duration_quantity': ?instance.durationQuantity,
  'codes': ?instance.codes,
  'count': ?instance.count,
  'idempotency_key': ?instance.idempotencyKey,
  'recipient_user_id': ?instance.recipientUserIdValue,
  'guild_id': ?instance.guildIdValue,
  'non_premium_only': ?instance.nonPremiumOnlyValue,
  'expires_in': ?instance.expiresInValue,
};
