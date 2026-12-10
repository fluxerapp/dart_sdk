// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/change_subscription_request.dart';
import '../models/claim_app_store_transaction_request.dart';
import '../models/claim_google_play_purchase_request.dart';
import '../models/current_subscription_price_response.dart';
import '../models/distribution_query_param.dart';
import '../models/premium_state_response.dart';
import '../models/price_ids_response.dart';
import '../models/snowflake_type.dart';
import '../models/store_billing_context_response.dart';
import '../models/store_purchase_claim_response.dart';
import '../models/store_purchase_list_response.dart';
import '../models/success_response.dart';
import '../models/sudo_verification_schema.dart';
import '../models/switch_to_list_price_response.dart';
import '../models/update_premium_perks_disabled_request.dart';
import '../models/url_response.dart';

part 'premium_api.g.dart';

@RestApi()
abstract class PremiumApi {
  factory PremiumApi(Dio dio, {String? baseUrl}) = _PremiumApi;

  /// Cancel pending subscription billing cycle change.
  ///
  /// Cancels a pending billing cycle change.
  @POST('/premium/cancel-pending-subscription-change')
  Future<void> cancelPendingSubscriptionChange();

  /// Cancel subscription.
  ///
  /// Cancels the premium subscription at the end of the billing period.
  @POST('/premium/cancel-subscription')
  Future<void> cancelSubscription();

  /// Change subscription billing cycle.
  ///
  /// Switches the subscription between monthly and yearly billing.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/premium/change-subscription')
  Future<void> changeSubscriptionBillingCycle({
    @Body() required ChangeSubscriptionRequest body,
  });

  /// Get current subscription price.
  ///
  /// Returns the price the current user pays for their subscription.
  @GET('/premium/current-subscription-price')
  Future<CurrentSubscriptionPriceResponse?> getCurrentSubscriptionPrice();

  /// Create customer portal.
  ///
  /// Creates a Stripe customer portal session for managing the subscription.
  @POST('/premium/customer-portal')
  Future<UrlResponse> createCustomerPortal();

  /// End premium grace period now.
  ///
  /// Ends the grace period after cancellation and removes premium right away.
  @POST('/premium/grace/end')
  Future<SuccessResponse> endPremiumGracePeriod();

  /// Set premium perks disabled.
  ///
  /// Turns premium perks off or back on without changing the subscription.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/premium/perks-disabled')
  Future<PremiumStateResponse> setPremiumPerksDisabled({
    @Body() required UpdatePremiumPerksDisabledRequest body,
  });

  /// Get Stripe price IDs.
  ///
  /// Returns the Stripe price IDs for premium based on location.
  ///
  /// [countryCode] - Two-letter country code for regional pricing. Only used when the server cannot geolocate the request; otherwise the request GeoIP country wins.
  ///
  /// [distribution] - Distribution the client build was sold through. Unknown or inactive values fall back to the standard price.
  @GET('/premium/price-ids')
  Future<PriceIdsResponse> getPriceIds({
    @Query('country_code') String? countryCode,
    @Query('distribution') DistributionQueryParam? distribution,
  });

  /// Reactivate subscription.
  ///
  /// Reactivates a cancelled premium subscription.
  @POST('/premium/reactivate-subscription')
  Future<void> reactivateSubscription();

  /// Get premium state.
  ///
  /// Returns the premium entitlement, perk state and billing data of the current user.
  ///
  /// [countryCode] - Two-letter country code for regional pricing. Only used when the server cannot geolocate the request; otherwise the request GeoIP country wins.
  ///
  /// [distribution] - Distribution the client build was sold through. Unknown or inactive values fall back to the standard price.
  @GET('/premium/state')
  Future<PremiumStateResponse> getPremiumState({
    @Query('country_code') String? countryCode,
    @Query('distribution') DistributionQueryParam? distribution,
  });

  @GET('/premium/store')
  Future<StoreBillingContextResponse> getStoreBillingContext();

  /// [body] - Name not received - field will be skipped.
  @POST('/premium/store/app-store/transactions')
  Future<StorePurchaseClaimResponse> claimAppStoreTransaction({
    @Body() required ClaimAppStoreTransactionRequest body,
  });

  /// [body] - Name not received - field will be skipped.
  @POST('/premium/store/google-play/purchases')
  Future<StorePurchaseClaimResponse> claimGooglePlayPurchase({
    @Body() required ClaimGooglePlayPurchaseRequest body,
  });

  @GET('/premium/store/purchases')
  Future<StorePurchaseListResponse> listStorePurchases();

  /// [body] - Name not received - field will be skipped.
  @DELETE('/premium/store/purchases/{purchase_id}')
  Future<void> releaseStorePurchase({
    @Path('purchase_id') required SnowflakeType purchaseId,
    @Body() SudoVerificationSchema? body,
  });

  /// Switch subscription to the current list price.
  ///
  /// Moves a grandfathered subscription to the current list price from the next billing period.
  @POST('/premium/switch-to-list-price')
  Future<SwitchToListPriceResponse> switchSubscriptionToListPrice();

  @POST('/premium/visionary/rejoin')
  Future<void> rejoinVisionaryGuild();
}
