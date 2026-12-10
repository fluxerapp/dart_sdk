// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'donation_checkout_request_interval_interval.dart';
import 'donation_currency.dart';

part 'donation_checkout_request.g.dart';

@JsonSerializable()
class DonationCheckoutRequest {
  const DonationCheckoutRequest({
    required this.amountCents,
    required this.currency,
    required this.interval,
    this.email,
  });

  factory DonationCheckoutRequest.fromJson(Map<String, Object?> json) =>
      _$DonationCheckoutRequestFromJson(json);

  @JsonKey(includeIfNull: false)
  final String? email;
  @JsonKey(name: 'amount_cents', defaultValue: 0)
  final int amountCents;
  @JsonKey(defaultValue: DonationCurrency.$unknown)
  final DonationCurrency currency;
  @JsonKey(includeIfNull: true)
  final DonationCheckoutRequestIntervalInterval? interval;

  Map<String, Object?> toJson() => _$DonationCheckoutRequestToJson(this);
}
