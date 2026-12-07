// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/donation_cancel_request.dart';
import '../models/donation_checkout_request.dart';
import '../models/donation_checkout_response.dart';
import '../models/donation_request_link_request.dart';

part 'donations_api.g.dart';

@RestApi()
abstract class DonationsApi {
  factory DonationsApi(Dio dio, {String? baseUrl}) = _DonationsApi;

  /// Cancel a recurring donation with a receipt link.
  ///
  /// Checks the signed cancel link from a recurring donation receipt and sets the donation to end at the close of the current billing period. Opening a link for a donation that already ends changes nothing.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/donations/cancel')
  Future<void> cancelDonationWithLink({
    @Body() required DonationCancelRequest body,
  });

  /// Create donation checkout session.
  ///
  /// Creates a Stripe checkout session for a one-time or recurring donation.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/donations/checkout')
  Future<DonationCheckoutResponse> createDonationCheckout({
    @Body() required DonationCheckoutRequest body,
  });

  /// Open donation management link.
  ///
  /// Checks the magic link token without consuming it and redirects to the donation management confirmation page.
  ///
  /// [token] - Magic link token for donor authentication.
  @GET('/donations/manage')
  Future<void> manageDonation({@Query('token') required String token});

  /// Redeem donation management link.
  ///
  /// Consumes the magic link token and redirects to the Stripe billing portal.
  ///
  /// [token] - Magic link token for donor authentication.
  @POST('/donations/manage')
  Future<void> redeemDonationMagicLink({@Query('token') required String token});

  /// Request donation management link.
  ///
  /// Sends a magic link email to the provided address for managing recurring donations.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/donations/request-link')
  Future<void> requestDonationMagicLink({
    @Body() required DonationRequestLinkRequest body,
  });
}
