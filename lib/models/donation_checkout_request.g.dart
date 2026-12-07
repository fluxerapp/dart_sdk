// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donation_checkout_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DonationCheckoutRequest _$DonationCheckoutRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DonationCheckoutRequest', json, ($checkedConvert) {
  final val = DonationCheckoutRequest(
    amountCents: $checkedConvert(
      'amount_cents',
      (v) => (v as num?)?.toInt() ?? 0,
    ),
    currency: $checkedConvert(
      'currency',
      (v) => v == null
          ? DonationCurrency.$unknown
          : DonationCurrency.fromJson(v as String),
    ),
    interval: $checkedConvert(
      'interval',
      (v) => v == null
          ? null
          : DonationCheckoutRequestIntervalInterval.fromJson(v as String),
    ),
    email: $checkedConvert('email', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'amountCents': 'amount_cents'});

Map<String, dynamic> _$DonationCheckoutRequestToJson(
  DonationCheckoutRequest instance,
) => <String, dynamic>{
  'email': ?instance.email,
  'amount_cents': instance.amountCents,
  'currency': instance.currency,
  'interval': instance.interval,
};
