// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/discovery_application_patch_request.dart';
import '../models/discovery_application_request.dart';
import '../models/discovery_application_response.dart';
import '../models/discovery_category_list_response.dart';
import '../models/discovery_channel_preview_response.dart';
import '../models/discovery_guild_list_response.dart';
import '../models/discovery_status_response.dart';
import '../models/guild_visit_start_response.dart';
import '../models/snowflake_type.dart';
import '../models/sort_by.dart';

part 'discovery_api.g.dart';

@RestApi()
abstract class DiscoveryApi {
  factory DiscoveryApi(Dio dio, {String? baseUrl}) = _DiscoveryApi;

  /// List discovery categories.
  ///
  /// Lists the available discovery categories.
  @GET('/discovery/categories')
  Future<DiscoveryCategoryListResponse> listDiscoveryCategories();

  /// Search discoverable guilds.
  ///
  /// Searches the guilds listed in discovery.
  ///
  /// [query] - Search query.
  ///
  /// [category] - Filter by category.
  ///
  /// [language] - Filter by primary community language.
  ///
  /// [tag] - Filter by a specific custom tag.
  ///
  /// [sortBy] - Sort order.
  ///
  /// [limit] - Number of results to return.
  ///
  /// [offset] - Pagination offset.
  @GET('/discovery/guilds')
  Future<DiscoveryGuildListResponse> searchDiscoveryGuilds({
    @Query('limit') int? limit = 24,
    @Query('offset') int? offset = 0,
    @Query('query') String? query,
    @Query('category') int? category,
    @Query('language') String? language,
    @Query('tag') String? tag,
    @Query('sort_by') SortBy? sortBy,
  });

  /// Preview a channel in a discoverable guild.
  ///
  /// Returns a preview of a channel in a guild listed in discovery.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [channelId] - The ID of the channel.
  @GET('/discovery/guilds/{guild_id}/channels/{channel_id}')
  Future<DiscoveryChannelPreviewResponse> getDiscoveryChannelPreview({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('channel_id') required SnowflakeType channelId,
  });

  /// Join a discoverable guild.
  ///
  /// Joins a guild listed in discovery without an invite.
  ///
  /// [guildId] - The ID of the guild.
  @POST('/discovery/guilds/{guild_id}/join')
  Future<void> joinDiscoveryGuild({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Visit a discoverable guild.
  ///
  /// Opens a guild listed in discovery without joining it.
  ///
  /// [guildId] - The ID of the guild.
  @POST('/discovery/guilds/{guild_id}/visit')
  Future<GuildVisitStartResponse> visitDiscoveryGuild({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Apply for guild discovery.
  ///
  /// Submits a discovery application for a guild. Requires the MANAGE_GUILD permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/guilds/{guild_id}/discovery')
  Future<DiscoveryApplicationResponse> applyForDiscovery({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() required DiscoveryApplicationRequest body,
  });

  /// Edit discovery application.
  ///
  /// Updates the discovery application of a guild. Requires the MANAGE_GUILD permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/guilds/{guild_id}/discovery')
  Future<DiscoveryApplicationResponse> editDiscoveryApplication({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() DiscoveryApplicationPatchRequest? body,
  });

  /// Withdraw discovery application.
  ///
  /// Withdraws a discovery application or removes the guild from discovery. Requires the MANAGE_GUILD permission.
  ///
  /// [guildId] - The ID of the guild.
  @DELETE('/guilds/{guild_id}/discovery')
  Future<void> withdrawDiscoveryApplication({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Get discovery status.
  ///
  /// Returns the discovery status and eligibility of a guild. Requires the MANAGE_GUILD permission.
  ///
  /// [guildId] - The ID of the guild.
  @GET('/guilds/{guild_id}/discovery')
  Future<DiscoveryStatusResponse> getDiscoveryStatus({
    @Path('guild_id') required SnowflakeType guildId,
  });
}
