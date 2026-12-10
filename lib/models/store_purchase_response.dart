// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_string_type.dart';
import 'store_environment.dart';
import 'store_provider.dart';
import 'store_purchase_kind.dart';
import 'store_purchase_state.dart';
import 'store_slot.dart';

part 'store_purchase_response.g.dart';

@JsonSerializable()
class StorePurchaseResponse {
  const StorePurchaseResponse({
    required this.id,
    required this.provider,
    required this.kind,
    required this.slot,
    required this.productId,
    required this.environment,
    required this.state,
    required this.entitled,
    required this.expiresAt,
    required this.entitledUntil,
    required this.willRenew,
    required this.giftCode,
    required this.createdAt,
  });

  factory StorePurchaseResponse.fromJson(Map<String, Object?> json) =>
      _$StorePurchaseResponseFromJson(json);

  @JsonKey(defaultValue: '')
  final SnowflakeStringType id;
  @JsonKey(defaultValue: StoreProvider.$unknown)
  final StoreProvider provider;
  @JsonKey(defaultValue: StorePurchaseKind.$unknown)
  final StorePurchaseKind kind;
  @JsonKey(defaultValue: StoreSlot.$unknown)
  final StoreSlot slot;
  @JsonKey(name: 'product_id', defaultValue: '')
  final String productId;
  @JsonKey(defaultValue: StoreEnvironment.$unknown)
  final StoreEnvironment environment;
  @JsonKey(defaultValue: StorePurchaseState.$unknown)
  final StorePurchaseState state;
  @JsonKey(defaultValue: false)
  final bool entitled;
  @JsonKey(includeIfNull: true, name: 'expires_at')
  final DateTime? expiresAt;
  @JsonKey(includeIfNull: true, name: 'entitled_until')
  final DateTime? entitledUntil;
  @JsonKey(includeIfNull: true, name: 'will_renew')
  final bool? willRenew;
  @JsonKey(includeIfNull: true, name: 'gift_code')
  final String? giftCode;
  @JsonKey(name: 'created_at', defaultValue: _$missingDateTime)
  final DateTime createdAt;

  Map<String, Object?> toJson() => _$StorePurchaseResponseToJson(this);
}

DateTime _$missingDateTime() =>
    DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
