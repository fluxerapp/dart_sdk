// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/billing_document_file_response.dart';
import '../models/billing_document_list_response.dart';
import '../models/create_checkout_session_request.dart';
import '../models/plutonium_withdraw_request.dart';
import '../models/plutonium_withdrawal_list_response.dart';
import '../models/self_serve_refund_eligibility_response.dart';
import '../models/self_serve_refund_response.dart';
import '../models/snowflake_type.dart';
import '../models/url_response.dart';
import '../models/webhook_received_response.dart';

part 'billing_api.g.dart';

@RestApi()
abstract class BillingApi {
  factory BillingApi(Dio dio, {String? baseUrl}) = _BillingApi;

  @GET('/premium/refund-eligibility')
  Future<SelfServeRefundEligibilityResponse> getSelfServeRefundEligibility();

  @POST('/premium/refund-latest')
  Future<SelfServeRefundResponse> selfServeRefundLatestPurchase();

  @GET('/premium/withdrawals')
  Future<PlutoniumWithdrawalListResponse> listPlutoniumWithdrawals();

  /// [body] - Name not received - field will be skipped.
  @POST('/premium/withdrawals/{purchase_id}')
  Future<SelfServeRefundResponse> withdrawPlutoniumPurchase({
    @Path('purchase_id') required String purchaseId,
    @Body() required PlutoniumWithdrawRequest body,
  });

  /// Create gift checkout session.
  ///
  /// Creates a checkout session for purchasing premium gifts to send to other users.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/stripe/checkout/gift')
  Future<UrlResponse> createGiftCheckoutSession({
    @Body() required CreateCheckoutSessionRequest body,
  });

  /// Create checkout session.
  ///
  /// Initiates a Stripe checkout session for user subscription purchases.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/stripe/checkout/subscription')
  Future<UrlResponse> createCheckoutSession({
    @Body() required CreateCheckoutSessionRequest body,
  });

  /// Process Stripe webhook.
  ///
  /// Handles incoming Stripe webhook events for payment processing and subscription management.
  @POST('/stripe/webhook')
  Future<WebhookReceivedResponse> processStripeWebhook();

  @GET('/users/@me/billing/documents')
  Future<BillingDocumentListResponse> listBillingDocuments({
    @Query('limit') int? limit = 50,
    @Query('before') DateTime? before,
  });

  @GET('/users/@me/billing/documents/{document_id}/pdf')
  Future<BillingDocumentFileResponse> downloadBillingDocument({
    @Path('document_id') required SnowflakeType documentId,
  });
}
