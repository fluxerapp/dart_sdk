// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'premium_price_announcement.dart';
import 'price_ids_response.dart';

part 'premium_pricing_state.g.dart';

@JsonSerializable()
class PremiumPricingState {
  const PremiumPricingState({
    required this.countryCode,
    required this.localized,
    required this.announcement,
  });

  factory PremiumPricingState.fromJson(Map<String, Object?> json) =>
      _$PremiumPricingStateFromJson(json);

  /// Country code used to resolve localized prices
  @JsonKey(includeIfNull: true, name: 'country_code')
  final String? countryCode;

  /// Localized checkout prices resolved from mirrored billing data
  @JsonKey(includeIfNull: true)
  final PriceIdsResponse? localized;

  /// A price change the apps announce to people in its country whose localized prices are in its currency and at or under its ceilings, or null
  @JsonKey(includeIfNull: true)
  final PremiumPriceAnnouncement? announcement;

  Map<String, Object?> toJson() => _$PremiumPricingStateToJson(this);
}
