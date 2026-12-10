// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/channel_invite_create_request.dart';
import '../models/guild_visit_start_response.dart';
import '../models/invite_metadata_list_response.dart';
import '../models/invite_metadata_response_schema.dart';
import '../models/invite_response_schema.dart';
import '../models/snowflake_type.dart';

part 'invites_api.g.dart';

@RestApi()
abstract class InvitesApi {
  factory InvitesApi(Dio dio, {String? baseUrl}) = _InvitesApi;

  /// Create channel invite.
  ///
  /// Creates an invite for a channel.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/channels/{channel_id}/invites')
  Future<InviteMetadataResponseSchema> createChannelInvite({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() ChannelInviteCreateRequest? body,
  });

  /// List channel invites.
  ///
  /// Lists the active invites for a channel.
  ///
  /// [channelId] - The ID of the channel.
  @GET('/channels/{channel_id}/invites')
  Future<InviteMetadataListResponse> listChannelInvites({
    @Path('channel_id') required SnowflakeType channelId,
  });

  /// List guild invites.
  ///
  /// Lists the active invites in a guild. Requires the MANAGE_GUILD permission.
  ///
  /// [guildId] - The ID of the guild.
  @GET('/guilds/{guild_id}/invites')
  Future<InviteMetadataListResponse> listGuildInvites({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Get invite information.
  ///
  /// Returns the details of an invite without using it.
  ///
  /// [inviteCode] - The unique invite code.
  @GET('/invites/{invite_code}')
  Future<InviteResponseSchema> getInvite({
    @Path('invite_code') required String inviteCode,
  });

  /// Accept invite.
  ///
  /// Accepts an invite and joins the guild or channel it points to.
  ///
  /// [inviteCode] - The unique invite code.
  @POST('/invites/{invite_code}')
  Future<InviteResponseSchema> acceptInvite({
    @Path('invite_code') required String inviteCode,
  });

  /// Delete invite.
  ///
  /// Deletes an invite.
  ///
  /// [inviteCode] - The unique invite code.
  @DELETE('/invites/{invite_code}')
  Future<void> deleteInvite({@Path('invite_code') required String inviteCode});

  /// Visit the guild of an invite.
  ///
  /// Opens the guild of an invite without joining it.
  ///
  /// [inviteCode] - The unique invite code.
  @POST('/invites/{invite_code}/visit')
  Future<GuildVisitStartResponse> visitInviteGuild({
    @Path('invite_code') required String inviteCode,
  });
}
