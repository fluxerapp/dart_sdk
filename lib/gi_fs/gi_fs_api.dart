// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/gif_featured_response.dart';
import '../models/gif_list_response.dart';
import '../models/gif_register_share_request.dart';
import '../models/gif_search_suggestions_response.dart';
import '../models/locale.dart';

part 'gi_fs_api.g.dart';

@RestApi()
abstract class GiFsApi {
  factory GiFsApi(Dio dio, {String? baseUrl}) = _GiFsApi;

  /// Get featured GIFs.
  ///
  /// Returns featured GIFs and categories from the active provider.
  ///
  /// [locale] - The locale code for the user interface language.
  @GET('/gifs/featured')
  Future<GifFeaturedResponse> getFeaturedGifs({
    @Query('locale') Locale? locale = Locale.enUs,
  });

  /// Register a GIF share.
  ///
  /// Tells the active GIF provider that a GIF was shared.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/gifs/register-share')
  Future<void> registerGifsShare({
    @Body() required GifRegisterShareRequest body,
  });

  /// Search GIFs.
  ///
  /// Searches GIFs from the active provider.
  ///
  /// [q] - The search query.
  ///
  /// [locale] - The locale code for the user interface language.
  @GET('/gifs/search')
  Future<GifListResponse> searchGifs({
    @Query('q') required String q,
    @Query('locale') Locale? locale = Locale.enUs,
  });

  /// Get GIF search suggestions.
  ///
  /// Returns search suggestions for a partial GIF query.
  ///
  /// [q] - The search query.
  ///
  /// [locale] - The locale code for the user interface language.
  @GET('/gifs/suggest')
  Future<GifSearchSuggestionsResponse> getGifsSearchSuggestions({
    @Query('q') required String q,
    @Query('locale') Locale? locale = Locale.enUs,
  });

  /// Get trending GIFs.
  ///
  /// Returns trending GIFs from the active provider.
  ///
  /// [locale] - The locale code for the user interface language.
  @GET('/gifs/trending')
  Future<GifListResponse> getTrendingGifs({
    @Query('locale') Locale? locale = Locale.enUs,
  });
}
