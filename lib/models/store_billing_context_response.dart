// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'store_billing_context_response_app_store.dart';
import 'store_billing_context_response_google_play.dart';
import 'store_blocking_provider.dart';
import 'store_purchase_blocked_reason.dart';

part 'store_billing_context_response.g.dart';

@JsonSerializable()
class StoreBillingContextResponse {
  const StoreBillingContextResponse({
    required this.appAccountToken,
    required this.appStore,
    required this.googlePlay,
    required this.purchaseBlockedReason,
    required this.blockingProvider,
  });

  factory StoreBillingContextResponse.fromJson(Map<String, Object?> json) =>
      _$StoreBillingContextResponseFromJson(json);

  @JsonKey(name: 'app_account_token', defaultValue: '')
  final String appAccountToken;
  @JsonKey(
    name: 'app_store',
    defaultValue: _$missingStoreBillingContextResponseAppStore,
  )
  final StoreBillingContextResponseAppStore appStore;
  @JsonKey(
    name: 'google_play',
    defaultValue: _$missingStoreBillingContextResponseGooglePlay,
  )
  final StoreBillingContextResponseGooglePlay googlePlay;
  @JsonKey(includeIfNull: true, name: 'purchase_blocked_reason')
  final StorePurchaseBlockedReason? purchaseBlockedReason;
  @JsonKey(includeIfNull: true, name: 'blocking_provider')
  final StoreBlockingProvider? blockingProvider;

  Map<String, Object?> toJson() => _$StoreBillingContextResponseToJson(this);
}

StoreBillingContextResponseAppStore
_$missingStoreBillingContextResponseAppStore() =>
    StoreBillingContextResponseAppStore.fromJson(const <String, dynamic>{});

StoreBillingContextResponseGooglePlay
_$missingStoreBillingContextResponseGooglePlay() =>
    StoreBillingContextResponseGooglePlay.fromJson(const <String, dynamic>{});
