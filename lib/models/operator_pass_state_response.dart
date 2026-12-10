// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'operator_pass_currency_schema.dart';
import 'operator_pass_holder_response.dart';
import 'operator_pass_phase_schema.dart';
import 'operator_pass_purchase_blocked_reason_schema.dart';
import 'operator_pass_withdrawal_rule_response.dart';

part 'operator_pass_state_response.g.dart';

@JsonSerializable()
class OperatorPassStateResponse {
  const OperatorPassStateResponse({
    required this.phase,
    required this.now,
    required this.currency,
    required this.priceMinor,
    required this.maxQuantity,
    required this.withdrawalRule,
    required this.quote,
    required this.holder,
    required this.purchaseBlockedReason,
    this.sellerPhone,
  });

  factory OperatorPassStateResponse.fromJson(Map<String, Object?> json) =>
      _$OperatorPassStateResponseFromJson(json);

  @JsonKey(defaultValue: OperatorPassPhaseSchema.$unknown)
  final OperatorPassPhaseSchema phase;
  @JsonKey(defaultValue: _$missingDateTime)
  final DateTime now;
  @JsonKey(defaultValue: OperatorPassCurrencySchema.$unknown)
  final OperatorPassCurrencySchema currency;
  @JsonKey(name: 'price_minor', defaultValue: 0)
  final int priceMinor;
  @JsonKey(name: 'max_quantity', defaultValue: 0)
  final int maxQuantity;
  @JsonKey(includeIfNull: true, name: 'withdrawal_rule')
  final OperatorPassWithdrawalRuleResponse? withdrawalRule;
  @JsonKey(defaultValue: '')
  final String quote;
  @JsonKey(includeIfNull: true)
  final OperatorPassHolderResponse? holder;
  @JsonKey(includeIfNull: true, name: 'purchase_blocked_reason')
  final OperatorPassPurchaseBlockedReasonSchema? purchaseBlockedReason;
  @JsonKey(includeIfNull: false, name: 'seller_phone')
  final String? sellerPhone;

  Map<String, Object?> toJson() => _$OperatorPassStateResponseToJson(this);
}

DateTime _$missingDateTime() =>
    DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
