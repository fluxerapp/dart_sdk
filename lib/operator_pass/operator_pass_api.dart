// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/operator_pass_certificate_file_response.dart';
import '../models/operator_pass_certificate_link_response.dart';
import '../models/operator_pass_certificate_response.dart';
import '../models/operator_pass_checkout_request.dart';
import '../models/operator_pass_checkout_response.dart';
import '../models/operator_pass_labs_greeting_request.dart';
import '../models/operator_pass_labs_join_response.dart';
import '../models/operator_pass_labs_operators_request.dart';
import '../models/operator_pass_latest_release_response.dart';
import '../models/operator_pass_listing_response.dart';
import '../models/operator_pass_listing_update_request.dart';
import '../models/operator_pass_offer_accept_request.dart';
import '../models/operator_pass_offer_create_request.dart';
import '../models/operator_pass_offer_response.dart';
import '../models/operator_pass_passes_response.dart';
import '../models/operator_pass_purchase_list_response.dart';
import '../models/operator_pass_purchase_response.dart';
import '../models/operator_pass_state_response.dart';
import '../models/operator_pass_visionary_turn_on_request.dart';
import '../models/operator_pass_wall_response.dart';
import '../models/operator_pass_withdraw_request.dart';

part 'operator_pass_api.g.dart';

@RestApi()
abstract class OperatorPassApi {
  factory OperatorPassApi(Dio dio, {String? baseUrl}) = _OperatorPassApi;

  @GET('/operator-pass/certificates/{token}')
  Future<OperatorPassCertificateResponse> getOperatorPassCertificate({
    @Path('token') required String token,
  });

  @GET('/operator-pass/certificates/{token}/pdf')
  Future<OperatorPassCertificateFileResponse> getOperatorPassCertificatePdf({
    @Path('token') required String token,
  });

  /// [body] - Name not received - field will be skipped.
  @POST('/operator-pass/checkout')
  Future<OperatorPassCheckoutResponse> createOperatorPassCheckout({
    @Body() OperatorPassCheckoutRequest? body,
  });

  /// [body] - Name not received - field will be skipped.
  @PUT('/operator-pass/labs-greeting')
  Future<OperatorPassPassesResponse> updateOperatorPassLabsGreeting({
    @Body() required OperatorPassLabsGreetingRequest body,
  });

  /// [body] - Name not received - field will be skipped.
  @PUT('/operator-pass/labs-operators')
  Future<OperatorPassPassesResponse> updateOperatorPassLabsOperators({
    @Body() required OperatorPassLabsOperatorsRequest body,
  });

  @POST('/operator-pass/labs/join')
  Future<OperatorPassLabsJoinResponse> joinOperatorPassLabs();

  @GET('/operator-pass/listing')
  Future<OperatorPassListingResponse> getOperatorPassListing();

  /// [body] - Name not received - field will be skipped.
  @PUT('/operator-pass/listing')
  Future<OperatorPassListingResponse> updateOperatorPassListing({
    @Body() required OperatorPassListingUpdateRequest body,
  });

  @GET('/operator-pass/offers/{offer_id}')
  Future<OperatorPassOfferResponse> getOperatorPassOffer({
    @Path('offer_id') required String offerId,
  });

  @DELETE('/operator-pass/offers/{offer_id}')
  Future<OperatorPassOfferResponse> withdrawOperatorPassOffer({
    @Path('offer_id') required String offerId,
  });

  /// [body] - Name not received - field will be skipped.
  @POST('/operator-pass/offers/{offer_id}/accept')
  Future<OperatorPassOfferResponse> acceptOperatorPassOffer({
    @Path('offer_id') required String offerId,
    @Body() required OperatorPassOfferAcceptRequest body,
  });

  @POST('/operator-pass/offers/{offer_id}/decline')
  Future<OperatorPassOfferResponse> declineOperatorPassOffer({
    @Path('offer_id') required String offerId,
  });

  @GET('/operator-pass/passes')
  Future<OperatorPassPassesResponse> listOperatorPasses();

  @POST('/operator-pass/passes/{pass_id}/certificate-link/reset')
  Future<OperatorPassCertificateLinkResponse> resetOperatorPassCertificateLink({
    @Path('pass_id') required String passId,
  });

  /// [body] - Name not received - field will be skipped.
  @POST('/operator-pass/passes/{pass_id}/offers')
  Future<OperatorPassOfferResponse> createOperatorPassOffer({
    @Path('pass_id') required String passId,
    @Body() OperatorPassOfferCreateRequest? body,
  });

  /// [body] - Name not received - field will be skipped.
  @POST('/operator-pass/passes/{pass_id}/withdraw')
  Future<OperatorPassPassesResponse> withdrawOperatorPass({
    @Path('pass_id') required String passId,
    @Body() required OperatorPassWithdrawRequest body,
  });

  @GET('/operator-pass/purchases')
  Future<OperatorPassPurchaseListResponse> listOperatorPassPurchases({
    @Query('session_id') String? sessionId,
  });

  /// [body] - Name not received - field will be skipped.
  @POST('/operator-pass/purchases/{purchase_id}/withdraw')
  Future<OperatorPassPurchaseResponse> withdrawOperatorPassPurchase({
    @Path('purchase_id') required String purchaseId,
    @Body() required OperatorPassWithdrawRequest body,
  });

  @GET('/operator-pass/releases/latest')
  Future<OperatorPassLatestReleaseResponse> getOperatorPassLatestRelease();

  @GET('/operator-pass/state')
  Future<OperatorPassStateResponse> getOperatorPassState({
    @Query('country_code') String? countryCode,
  });

  /// [body] - Name not received - field will be skipped.
  @POST('/operator-pass/visionary/turn-on')
  Future<OperatorPassPassesResponse> turnOnOperatorPassVisionary({
    @Body() required OperatorPassVisionaryTurnOnRequest body,
  });

  @GET('/operator-pass/wall')
  Future<OperatorPassWallResponse> getOperatorPassWall();
}
