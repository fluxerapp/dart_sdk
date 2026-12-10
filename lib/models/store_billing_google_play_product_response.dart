// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'store_slot.dart';

part 'store_billing_google_play_product_response.g.dart';

@JsonSerializable()
class StoreBillingGooglePlayProductResponse {
  const StoreBillingGooglePlayProductResponse({
    required this.productId,
    required this.basePlanId,
    required this.slot,
  });

  factory StoreBillingGooglePlayProductResponse.fromJson(
    Map<String, Object?> json,
  ) => _$StoreBillingGooglePlayProductResponseFromJson(json);

  @JsonKey(name: 'product_id', defaultValue: '')
  final String productId;
  @JsonKey(includeIfNull: true, name: 'base_plan_id')
  final String? basePlanId;
  @JsonKey(defaultValue: StoreSlot.$unknown)
  final StoreSlot slot;

  Map<String, Object?> toJson() =>
      _$StoreBillingGooglePlayProductResponseToJson(this);
}
