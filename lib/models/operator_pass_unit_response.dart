// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'operator_pass_offer_response.dart';
import 'operator_pass_offer_user_response.dart';
import 'operator_pass_unit_response_source_source.dart';
import 'operator_pass_unit_status_schema.dart';

part 'operator_pass_unit_response.g.dart';

@JsonSerializable()
class OperatorPassUnitResponse {
  const OperatorPassUnitResponse({
    required this.id,
    required this.source,
    required this.status,
    required this.purchaseId,
    required this.deliveredAt,
    required this.paused,
    required this.canPassOn,
    required this.canWithdraw,
    required this.withdrawalEndsAt,
    required this.offer,
    required this.certificateNumber,
    this.purchasedAt,
    this.withdrawalEndsOn,
    this.receivedFrom,
  });

  factory OperatorPassUnitResponse.fromJson(Map<String, Object?> json) =>
      _$OperatorPassUnitResponseFromJson(json);

  @JsonKey(defaultValue: '')
  final String id;
  @JsonKey(defaultValue: OperatorPassUnitResponseSourceSource.$unknown)
  final OperatorPassUnitResponseSourceSource source;
  @JsonKey(defaultValue: OperatorPassUnitStatusSchema.$unknown)
  final OperatorPassUnitStatusSchema status;
  @JsonKey(includeIfNull: true, name: 'purchase_id')
  final String? purchaseId;
  @JsonKey(name: 'delivered_at', defaultValue: _$missingDateTime)
  final DateTime deliveredAt;
  @JsonKey(includeIfNull: false, name: 'purchased_at')
  final DateTime? purchasedAt;
  @JsonKey(defaultValue: false)
  final bool paused;
  @JsonKey(name: 'can_pass_on', defaultValue: false)
  final bool canPassOn;
  @JsonKey(name: 'can_withdraw', defaultValue: false)
  final bool canWithdraw;
  @JsonKey(includeIfNull: true, name: 'withdrawal_ends_at')
  final DateTime? withdrawalEndsAt;
  @JsonKey(includeIfNull: false, name: 'withdrawal_ends_on')
  final DateTime? withdrawalEndsOn;
  @JsonKey(includeIfNull: true)
  final OperatorPassOfferResponse? offer;
  @JsonKey(includeIfNull: false, name: 'received_from')
  final OperatorPassOfferUserResponse? receivedFrom;
  @JsonKey(includeIfNull: true, name: 'certificate_number')
  final int? certificateNumber;

  Map<String, Object?> toJson() => _$OperatorPassUnitResponseToJson(this);
}

DateTime _$missingDateTime() =>
    DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
