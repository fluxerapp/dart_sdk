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

  /// Donor email address. Required for a recurring donation. A one-time donation ignores it and Stripe Checkout asks for the email.
  @JsonKey(includeIfNull: false)
  final String? email;

  /// Donation amount in minor units for the selected currency
  @JsonKey(name: 'amount_cents', defaultValue: 0)
  final int amountCents;

  /// Currency for the donation
  @JsonKey(defaultValue: DonationCurrency.$unknown)
  final DonationCurrency currency;

  /// Billing interval (null for one-time donation)
  @JsonKey(includeIfNull: true)
  final DonationCheckoutRequestIntervalInterval? interval;

  Map<String, Object?> toJson() => _$DonationCheckoutRequestToJson(this);
}
