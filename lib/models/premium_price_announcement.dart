// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'premium_price_announcement.g.dart';

@JsonSerializable()
class PremiumPriceAnnouncement {
  const PremiumPriceAnnouncement({
    required this.id,
    required this.country,
    required this.currency,
    required this.monthlyCeilingMinor,
    required this.yearlyCeilingMinor,
  });

  factory PremiumPriceAnnouncement.fromJson(Map<String, Object?> json) =>
      _$PremiumPriceAnnouncementFromJson(json);

  @JsonKey(defaultValue: '')
  final String id;

  /// ISO 3166-1 alpha-2 code of the country where the price was lowered
  @JsonKey(defaultValue: '')
  final String country;
  @JsonKey(defaultValue: '')
  final String currency;
  @JsonKey(name: 'monthly_ceiling_minor', defaultValue: 0)
  final int monthlyCeilingMinor;
  @JsonKey(name: 'yearly_ceiling_minor', defaultValue: 0)
  final int yearlyCeilingMinor;

  Map<String, Object?> toJson() => _$PremiumPriceAnnouncementToJson(this);
}
