// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'premium_currency.dart';
import 'price_distribution_response.dart';

part 'price_ids_response.g.dart';

@JsonSerializable()
class PriceIdsResponse {
  const PriceIdsResponse({
    required this.currency,
    required this.giftCurrency,
    required this.distribution,
    this.monthly,
    this.yearly,
    this.gift1Month,
    this.gift6Month,
    this.gift1Year,
    this.monthlyAmountMinor,
    this.yearlyAmountMinor,
    this.gift1MonthAmountMinor,
    this.gift6MonthAmountMinor,
    this.gift1YearAmountMinor,
    this.giftMaxQuantity,
  });

  factory PriceIdsResponse.fromJson(Map<String, Object?> json) =>
      _$PriceIdsResponseFromJson(json);

  /// Stripe price ID for the monthly subscription
  @JsonKey(includeIfNull: false)
  final String? monthly;

  /// Stripe price ID for the yearly subscription
  @JsonKey(includeIfNull: false)
  final String? yearly;

  /// Stripe price ID for the 1 month gift
  @JsonKey(includeIfNull: false, name: 'gift_1_month')
  final String? gift1Month;

  /// Stripe price ID for the 6 month gift, null when it is not sold
  @JsonKey(includeIfNull: false, name: 'gift_6_month')
  final String? gift6Month;

  /// Stripe price ID for the 1 year gift
  @JsonKey(includeIfNull: false, name: 'gift_1_year')
  final String? gift1Year;

  /// Monthly price amount in the currency minor unit
  @JsonKey(includeIfNull: false, name: 'monthly_amount_minor')
  final int? monthlyAmountMinor;

  /// Yearly price amount in the currency minor unit
  @JsonKey(includeIfNull: false, name: 'yearly_amount_minor')
  final int? yearlyAmountMinor;

  /// Gift 1 month price amount in the currency minor unit
  @JsonKey(includeIfNull: false, name: 'gift_1_month_amount_minor')
  final int? gift1MonthAmountMinor;

  /// Gift 6 month price amount in the currency minor unit
  @JsonKey(includeIfNull: false, name: 'gift_6_month_amount_minor')
  final int? gift6MonthAmountMinor;

  /// Gift 1 year price amount in the currency minor unit
  @JsonKey(includeIfNull: false, name: 'gift_1_year_amount_minor')
  final int? gift1YearAmountMinor;

  /// Most gifts of one length one gift checkout can buy
  @JsonKey(includeIfNull: false, name: 'gift_max_quantity')
  final int? giftMaxQuantity;

  /// Currency for the prices
  @JsonKey(defaultValue: '')
  final PremiumCurrency currency;

  /// Currency for gift prices, null when no gift prices are configured
  @JsonKey(includeIfNull: true, name: 'gift_currency')
  final PremiumCurrency? giftCurrency;

  /// Distribution whose channel price the amounts include, or null for the standard price
  @JsonKey(includeIfNull: true)
  final PriceDistributionResponse? distribution;

  Map<String, Object?> toJson() => _$PriceIdsResponseToJson(this);
}
