// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'self_serve_refund_ineligibility_reason.dart';
import 'self_serve_refund_provider.dart';

part 'self_serve_refund_eligibility_response.g.dart';

@JsonSerializable()
class SelfServeRefundEligibilityResponse {
  const SelfServeRefundEligibilityResponse({
    required this.eligible,
    required this.reason,
    required this.invoiceId,
    required this.invoiceAmountPaidCents,
    required this.currency,
    required this.paidAt,
    required this.refundWindowExpiresAt,
    required this.cooldownExpiresAt,
    required this.cancelsSubscription,
    required this.provider,
  });

  factory SelfServeRefundEligibilityResponse.fromJson(
    Map<String, Object?> json,
  ) => _$SelfServeRefundEligibilityResponseFromJson(json);

  @JsonKey(defaultValue: false)
  final bool eligible;
  @JsonKey(includeIfNull: true)
  final SelfServeRefundIneligibilityReason? reason;
  @JsonKey(includeIfNull: true, name: 'invoice_id')
  final String? invoiceId;
  @JsonKey(includeIfNull: true, name: 'invoice_amount_paid_cents')
  final int? invoiceAmountPaidCents;
  @JsonKey(includeIfNull: true)
  final String? currency;
  @JsonKey(includeIfNull: true, name: 'paid_at')
  final String? paidAt;
  @JsonKey(includeIfNull: true, name: 'refund_window_expires_at')
  final String? refundWindowExpiresAt;
  @JsonKey(includeIfNull: true, name: 'cooldown_expires_at')
  final String? cooldownExpiresAt;
  @JsonKey(name: 'cancels_subscription', defaultValue: false)
  final bool cancelsSubscription;
  @JsonKey(includeIfNull: true)
  final SelfServeRefundProvider? provider;

  Map<String, Object?> toJson() =>
      _$SelfServeRefundEligibilityResponseToJson(this);
}
