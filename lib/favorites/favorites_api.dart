// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/any_favorite_item_list_response.dart';
import '../models/any_favorite_item_response.dart';
import '../models/any_favorites_search_response.dart';
import '../models/bulk_unfavorite_request.dart';
import '../models/favorite_item_list_response.dart';
import '../models/favorite_item_request.dart';
import '../models/favorite_item_response.dart';
import '../models/favorites_state_response.dart';
import '../models/has.dart';
import '../models/int32_type.dart';
import '../models/snowflake_type.dart';
import '../models/update_favorite_item_request.dart';

part 'favorites_api.g.dart';

@RestApi()
abstract class FavoritesApi {
  factory FavoritesApi(Dio dio, {String? baseUrl}) = _FavoritesApi;

  /// List favorites.
  ///
  /// Pages through favorites, newest first, with an optional kind filter. With kind message it pages through bookmarked messages instead, which are never listed together with media.
  ///
  /// [cursor] - Return items older than this item.
  ///
  /// [limit] - Items per page, default 200.
  ///
  /// [kind] - Comma list of kinds.
  @GET('/users/@me/favorites')
  Future<AnyFavoriteItemListResponse> listFavoriteItems({
    @Query('cursor') SnowflakeType? cursor,
    @Query('limit') Int32Type? limit,
    @Query('kind') String? kind,
  });

  /// Favorite an item.
  ///
  /// Favorites an attachment, embed, GIF or link at once and fills in its details in the background. A message source bookmarks the message and keeps a copy of it as it is now. Favoriting something already favorited returns it with status 200.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/favorites')
  Future<AnyFavoriteItemResponse> favoriteItem({
    @Body() required FavoriteItemRequest body,
  });

  /// Get the favorites to keep in memory.
  ///
  /// Returns the items a client keeps in memory, in pages. In local mode that is every item, in server mode the newest ram_limit items.
  ///
  /// [cursor] - Opaque cursor from the previous page.
  @GET('/users/@me/favorites/boot')
  Future<FavoriteItemListResponse> bootFavoriteItems({
    @Query('cursor') String? cursor,
  });

  /// Unfavorite several items.
  ///
  /// Unfavorites up to 100 items. Bookmarked messages in the list are removed as well.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/favorites/bulk-delete')
  Future<void> bulkUnfavoriteItems({
    @Body() required BulkUnfavoriteRequest body,
  });

  /// Search favorites.
  ///
  /// Searches names, tags, alt text, filenames and GIF titles of favorites. With kind message it searches the saved copies of bookmarked messages, with optional community, channel, author and file filters.
  ///
  /// [q] - Search text.
  ///
  /// [limit] - Results per page, default 25.
  ///
  /// [cursor] - Opaque cursor from the previous page.
  ///
  /// [guildId] - With kind message, only bookmarks from this community.
  ///
  /// [channelId] - With kind message, only bookmarks from this channel.
  ///
  /// [authorId] - With kind message, only bookmarks of messages by this user.
  ///
  /// [has] - With kind message, only bookmarks of messages with files.
  @GET('/users/@me/favorites/search')
  Future<AnyFavoritesSearchResponse> searchFavoriteItems({
    @Query('q') required String q,
    @Query('kind') String? kind,
    @Query('limit') Int32Type? limit,
    @Query('cursor') String? cursor,
    @Query('guild_id') SnowflakeType? guildId,
    @Query('channel_id') SnowflakeType? channelId,
    @Query('author_id') SnowflakeType? authorId,
    @Query('has') Has? has,
  });

  /// Get favorites state.
  ///
  /// Returns the client mode, item count and collection version.
  @GET('/users/@me/favorites/state')
  Future<FavoritesStateResponse> getFavoritesState();

  /// Favorite an uploaded file.
  ///
  /// Favorites a file from your device. The request body is the file itself, with its type in Content-Type and an optional URL-encoded name in X-Filename. The file must be an image, GIF, video or audio file, and the usual attachment size limit applies. Fluxer keeps the file. Uploading a file that is already a favorite returns that favorite with status 200.
  @POST('/users/@me/favorites/upload')
  Future<FavoriteItemResponse> uploadFavoriteItem();

  /// Get a favorite.
  ///
  /// Returns one favorite or bookmarked message.
  ///
  /// [itemId] - Favorite ID.
  @GET('/users/@me/favorites/{item_id}')
  Future<AnyFavoriteItemResponse> getFavoriteItem({
    @Path('item_id') required SnowflakeType itemId,
  });

  /// Edit a favorite.
  ///
  /// Changes the name, alt text or tags of a favorite. For a bookmarked message it changes its label and tags, and a null name clears the label.
  ///
  /// [itemId] - Favorite ID.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/users/@me/favorites/{item_id}')
  Future<AnyFavoriteItemResponse> updateFavoriteItem({
    @Path('item_id') required SnowflakeType itemId,
    @Body() UpdateFavoriteItemRequest? body,
  });

  /// Unfavorite an item.
  ///
  /// Unfavorites the item, or removes the bookmark and its saved copy.
  ///
  /// [itemId] - Favorite ID.
  @DELETE('/users/@me/favorites/{item_id}')
  Future<void> unfavoriteItem({@Path('item_id') required SnowflakeType itemId});

  /// Restore the file of a favorite.
  ///
  /// For a favorite whose original is gone. The request body is the file itself, with its type in Content-Type and an optional URL-encoded name in X-Filename. When the favorite knows its file, the upload must be that file. The usual attachment size limit applies.
  ///
  /// [itemId] - Favorite ID.
  @PUT('/users/@me/favorites/{item_id}/file')
  Future<FavoriteItemResponse> restoreFavoriteFile({
    @Path('item_id') required SnowflakeType itemId,
  });
}
