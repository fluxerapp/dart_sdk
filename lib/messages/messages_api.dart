// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/attachment_access_token_request.dart';
import '../models/attachment_access_token_response.dart';
import '../models/refresh_attachment_urls_request.dart';
import '../models/refresh_attachment_urls_response.dart';

part 'messages_api.g.dart';

@RestApi()
abstract class MessagesApi {
  factory MessagesApi(Dio dio, {String? baseUrl}) = _MessagesApi;

  /// Refresh attachment URLs.
  ///
  /// Returns freshly signed copies of attachment URLs.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/attachments/refresh-urls')
  Future<RefreshAttachmentUrlsResponse> refreshAttachmentUrls({
    @Body() required RefreshAttachmentUrlsRequest body,
  });

  /// Create an attachment token.
  ///
  /// Creates a short-lived token for opening one attachment without a header.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/attachment-token')
  Future<AttachmentAccessTokenResponse> createAttachmentToken({
    @Body() required AttachmentAccessTokenRequest body,
  });
}
