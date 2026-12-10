// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/gift_code_response.dart';

part 'gifts_api.g.dart';

@RestApi()
abstract class GiftsApi {
  factory GiftsApi(Dio dio, {String? baseUrl}) = _GiftsApi;

  /// Get gift code.
  ///
  /// Returns details about a gift code.
  ///
  /// [code] - The gift code.
  @GET('/gifts/{code}')
  Future<GiftCodeResponse> getGiftCode({@Path('code') required String code});

  /// Redeem gift code.
  ///
  /// Redeems a gift code for the current user.
  ///
  /// [code] - The gift code.
  @POST('/gifts/{code}/redeem')
  Future<void> redeemGiftCode({@Path('code') required String code});
}
