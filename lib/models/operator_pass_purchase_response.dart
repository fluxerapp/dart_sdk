// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'operator_pass_currency_schema.dart';
import 'operator_pass_purchase_response_pages.dart';
import 'operator_pass_purchase_response_refusal_reason_refusal_reason.dart';
import 'operator_pass_purchase_status_schema.dart';

part 'operator_pass_purchase_response.g.dart';

@JsonSerializable()
class OperatorPassPurchaseResponse {
  const OperatorPassPurchaseResponse({
    required this.id,
    required this.status,
    required this.orderNumber,
    required this.quantity,
    required this.amountMinor,
    required this.currency,
    required this.purchasedAt,
    required this.deliveredAt,
    required this.waiverConsentAt,
    required this.withdrawalCountry,
    required this.withdrawalEndsAt,
    required this.certificateAvailable,
    required this.withdrawnAt,
    required this.pages,
    required this.canWithdraw,
    required this.refundableMinor,
    required this.certificateEmailed,
    required this.refusalReason,
    this.withdrawalEndsOn,
  });

  factory OperatorPassPurchaseResponse.fromJson(Map<String, Object?> json) =>
      _$OperatorPassPurchaseResponseFromJson(json);

  @JsonKey(defaultValue: '')
  final String id;
  @JsonKey(defaultValue: OperatorPassPurchaseStatusSchema.$unknown)
  final OperatorPassPurchaseStatusSchema status;
  @JsonKey(includeIfNull: true, name: 'order_number')
  final String? orderNumber;
  @JsonKey(defaultValue: 0)
  final int quantity;
  @JsonKey(name: 'amount_minor', defaultValue: 0)
  final int amountMinor;
  @JsonKey(defaultValue: OperatorPassCurrencySchema.$unknown)
  final OperatorPassCurrencySchema currency;
  @JsonKey(includeIfNull: true, name: 'purchased_at')
  final DateTime? purchasedAt;
  @JsonKey(includeIfNull: true, name: 'delivered_at')
  final DateTime? deliveredAt;
  @JsonKey(includeIfNull: true, name: 'waiver_consent_at')
  final DateTime? waiverConsentAt;
  @JsonKey(includeIfNull: true, name: 'withdrawal_country')
  final String? withdrawalCountry;
  @JsonKey(includeIfNull: true, name: 'withdrawal_ends_at')
  final DateTime? withdrawalEndsAt;
  @JsonKey(includeIfNull: false, name: 'withdrawal_ends_on')
  final DateTime? withdrawalEndsOn;
  @JsonKey(name: 'certificate_available', defaultValue: false)
  final bool certificateAvailable;
  @JsonKey(includeIfNull: true, name: 'withdrawn_at')
  final DateTime? withdrawnAt;
  @JsonKey(defaultValue: <OperatorPassPurchaseResponsePages>[])
  final List<OperatorPassPurchaseResponsePages> pages;
  @JsonKey(name: 'can_withdraw', defaultValue: false)
  final bool canWithdraw;
  @JsonKey(name: 'refundable_minor', defaultValue: 0)
  final int refundableMinor;
  @JsonKey(name: 'certificate_emailed', defaultValue: false)
  final bool certificateEmailed;
  @JsonKey(includeIfNull: true, name: 'refusal_reason')
  final OperatorPassPurchaseResponseRefusalReasonRefusalReason? refusalReason;

  Map<String, Object?> toJson() => _$OperatorPassPurchaseResponseToJson(this);
}
