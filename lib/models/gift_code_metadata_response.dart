// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'gift_claim_rules_response.dart';
import 'gift_code_duration_type_schema.dart';
import 'gift_share_state_schema.dart';
import 'user_partial_response.dart';

part 'gift_code_metadata_response.g.dart';

@JsonSerializable()
class GiftCodeMetadataResponse {
  const GiftCodeMetadataResponse({
    required this.code,
    required this.durationType,
    required this.durationQuantity,
    required this.createdBy,
    required this.rules,
    required this.createdAt,
    required this.purchasedAt,
    required this.state,
    required this.shareCode,
    required this.linkExpiresAt,
    this.redeemedAt,
    this.redeemedBy,
  });

  factory GiftCodeMetadataResponse.fromJson(Map<String, Object?> json) =>
      _$GiftCodeMetadataResponseFromJson(json);

  /// The ID of the gift for the owner routes. Links use share_code.
  @JsonKey(defaultValue: '')
  final String code;

  /// Duration unit for the gift entitlement
  @JsonKey(
    name: 'duration_type',
    defaultValue: GiftCodeDurationTypeSchema.$unknown,
  )
  final GiftCodeDurationTypeSchema durationType;

  /// Duration quantity for the selected duration unit
  @JsonKey(name: 'duration_quantity', defaultValue: 0)
  final int durationQuantity;

  /// The user who created the gift code
  @JsonKey(name: 'created_by', defaultValue: _$missingUserPartialResponse)
  final UserPartialResponse createdBy;

  /// Who can claim the gift
  @JsonKey(defaultValue: _$missingGiftClaimRulesResponse)
  final GiftClaimRulesResponse rules;

  /// Timestamp when the gift code was created
  @JsonKey(name: 'created_at', defaultValue: _$missingDateTime)
  final DateTime createdAt;

  /// When the gift was bought, in UTC
  @JsonKey(name: 'purchased_at', defaultValue: _$missingDateTime)
  final DateTime purchasedAt;

  /// Timestamp when the gift code was redeemed
  @JsonKey(includeIfNull: false, name: 'redeemed_at')
  final DateTime? redeemedAt;

  /// The user who redeemed the gift code
  @JsonKey(includeIfNull: false, name: 'redeemed_by')
  final UserPartialResponse? redeemedBy;
  @JsonKey(defaultValue: GiftShareStateSchema.$unknown)
  final GiftShareStateSchema state;

  /// The code that goes in the gift link, or null when the gift is held
  @JsonKey(includeIfNull: true, name: 'share_code')
  final String? shareCode;

  /// When the current link stops working, or null for never
  @JsonKey(includeIfNull: true, name: 'link_expires_at')
  final DateTime? linkExpiresAt;

  Map<String, Object?> toJson() => _$GiftCodeMetadataResponseToJson(this);
}

DateTime _$missingDateTime() =>
    DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);

GiftClaimRulesResponse _$missingGiftClaimRulesResponse() =>
    GiftClaimRulesResponse.fromJson(const <String, dynamic>{});

UserPartialResponse _$missingUserPartialResponse() =>
    UserPartialResponse.fromJson(const <String, dynamic>{});
