// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/global_search_messages_request.dart';
import '../models/message_search_response.dart';
import '../models/with_saved_query_type.dart';

part 'search_api.g.dart';

@RestApi()
abstract class SearchApi {
  factory SearchApi(Dio dio, {String? baseUrl}) = _SearchApi;

  /// Search messages.
  ///
  /// Searches messages across the guilds and channels the user can access.
  ///
  /// [withSaved] - Whether to include the saved field on each returned message, telling if the current user saved it. Ignored for bots.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/search/messages')
  Future<MessageSearchResponse> searchMessages({
    @Query('with_saved') WithSavedQueryType? withSaved,
    @Body() GlobalSearchMessagesRequest? body,
  });
}
