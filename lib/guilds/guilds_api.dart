// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/audit_log_action_type_input.dart';
import '../models/channel_create_request.dart';
import '../models/channel_list_response.dart';
import '../models/channel_position_update_request.dart';
import '../models/channel_response.dart';
import '../models/guild_audit_log_list_response.dart';
import '../models/guild_ban_create_request.dart';
import '../models/guild_ban_list_response.dart';
import '../models/guild_ban_response.dart';
import '../models/guild_create_request.dart';
import '../models/guild_delete_request.dart';
import '../models/guild_emoji_bulk_create_request.dart';
import '../models/guild_emoji_bulk_create_response.dart';
import '../models/guild_emoji_clone_request.dart';
import '../models/guild_emoji_create_request.dart';
import '../models/guild_emoji_response.dart';
import '../models/guild_emoji_update_request.dart';
import '../models/guild_emoji_with_user_list_response.dart';
import '../models/guild_list_response.dart';
import '../models/guild_member_list_response.dart';
import '../models/guild_member_response.dart';
import '../models/guild_member_search_request.dart';
import '../models/guild_member_search_response.dart';
import '../models/guild_member_update_request.dart';
import '../models/guild_response.dart';
import '../models/guild_role_create_request.dart';
import '../models/guild_role_hoist_positions_request.dart';
import '../models/guild_role_list_response.dart';
import '../models/guild_role_member_counts_response.dart';
import '../models/guild_role_positions_request.dart';
import '../models/guild_role_response.dart';
import '../models/guild_role_update_request.dart';
import '../models/guild_self_assignable_role_section_list_response.dart';
import '../models/guild_self_assignable_role_sections_update_request.dart';
import '../models/guild_sticker_bulk_create_request.dart';
import '../models/guild_sticker_bulk_create_response.dart';
import '../models/guild_sticker_clone_request.dart';
import '../models/guild_sticker_create_request.dart';
import '../models/guild_sticker_response.dart';
import '../models/guild_sticker_update_request.dart';
import '../models/guild_sticker_with_user_list_response.dart';
import '../models/guild_transfer_ownership_with_verification_request.dart';
import '../models/guild_update_request.dart';
import '../models/guild_vanity_url_response.dart';
import '../models/guild_vanity_url_update_request.dart';
import '../models/guild_vanity_url_update_response.dart';
import '../models/int32_type.dart';
import '../models/my_guild_member_update_request.dart';
import '../models/snowflake_type.dart';
import '../models/sudo_verification_schema.dart';
import '../models/voice_state_response.dart';
import '../models/voice_state_update_self_request.dart';
import '../models/voice_state_update_user_request.dart';

part 'guilds_api.g.dart';

@RestApi()
abstract class GuildsApi {
  factory GuildsApi(Dio dio, {String? baseUrl}) = _GuildsApi;

  /// Create guild.
  ///
  /// Creates a new guild owned by the current user.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/guilds')
  Future<GuildResponse> createGuild({@Body() required GuildCreateRequest body});

  /// Get guild information.
  ///
  /// Returns a guild the current user is a member of or visiting. Bearer tokens require the guilds scope.
  ///
  /// [guildId] - The ID of the guild.
  @GET('/guilds/{guild_id}')
  Future<GuildResponse> getGuild({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Update guild settings.
  ///
  /// Updates the settings of a guild. Requires the MANAGE_GUILD permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/guilds/{guild_id}')
  Future<GuildResponse> updateGuild({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() GuildUpdateRequest? body,
  });

  /// List guild audit logs.
  ///
  /// Lists audit log entries for the guild. Requires the VIEW_AUDIT_LOG permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [limit] - Maximum number of audit log entries to return (1-100).
  ///
  /// [before] - Get entries before this audit log entry ID.
  ///
  /// [after] - Get entries after this audit log entry ID.
  ///
  /// [userId] - Filter entries by the user who performed the action.
  ///
  /// [actionType] - Filter entries by the type of action.
  @GET('/guilds/{guild_id}/audit-logs')
  Future<GuildAuditLogListResponse> listGuildAuditLogs({
    @Path('guild_id') required SnowflakeType guildId,
    @Query('limit') Int32Type? limit,
    @Query('before') SnowflakeType? before,
    @Query('after') SnowflakeType? after,
    @Query('user_id') SnowflakeType? userId,
    @Query('action_type') AuditLogActionTypeInput? actionType,
  });

  /// List guild bans.
  ///
  /// Lists the bans in a guild. Requires the BAN_MEMBERS permission.
  ///
  /// [guildId] - The ID of the guild.
  @GET('/guilds/{guild_id}/bans')
  Future<GuildBanListResponse> listGuildBans({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Get guild ban.
  ///
  /// Returns the ban for a user in a guild. Requires the BAN_MEMBERS permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [userId] - The ID of the user.
  @GET('/guilds/{guild_id}/bans/{user_id}')
  Future<GuildBanResponse> getGuildBan({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('user_id') required SnowflakeType userId,
  });

  /// Ban guild member.
  ///
  /// Bans a user from a guild. Requires the BAN_MEMBERS permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [userId] - The ID of the user.
  ///
  /// [body] - Name not received - field will be skipped.
  @PUT('/guilds/{guild_id}/bans/{user_id}')
  Future<void> banGuildMember({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('user_id') required SnowflakeType userId,
    @Body() GuildBanCreateRequest? body,
  });

  /// Unban guild member.
  ///
  /// Removes a user's ban from a guild. Requires the BAN_MEMBERS permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [userId] - The ID of the user.
  @DELETE('/guilds/{guild_id}/bans/{user_id}')
  Future<void> unbanGuildMember({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('user_id') required SnowflakeType userId,
  });

  /// List guild channels.
  ///
  /// Lists the channels in a guild the current user can view.
  ///
  /// [guildId] - The ID of the guild.
  @GET('/guilds/{guild_id}/channels')
  Future<ChannelListResponse> listGuildChannels({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Create guild channel.
  ///
  /// Creates a channel in a guild. Requires the MANAGE_CHANNELS permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/guilds/{guild_id}/channels')
  Future<ChannelResponse> createGuildChannel({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() required ChannelCreateRequest body,
  });

  /// Update channel positions.
  ///
  /// Reorders the channels of a guild. Requires the MANAGE_CHANNELS permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/guilds/{guild_id}/channels')
  Future<void> updateGuildChannelPositions({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() required ChannelPositionUpdateRequest body,
  });

  /// Delete guild.
  ///
  /// Permanently deletes a guild. Requires guild ownership and sudo mode.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/guilds/{guild_id}/delete')
  Future<void> deleteGuild({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() GuildDeleteRequest? body,
  });

  /// Create guild emoji.
  ///
  /// Uploads a new custom emoji to the guild. Requires the CREATE_EXPRESSIONS permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/guilds/{guild_id}/emojis')
  Future<GuildEmojiResponse> createGuildEmoji({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() required GuildEmojiCreateRequest body,
  });

  /// List guild emojis.
  ///
  /// Lists all custom emojis in the guild.
  ///
  /// [guildId] - The ID of the guild.
  @GET('/guilds/{guild_id}/emojis')
  Future<GuildEmojiWithUserListResponse> listGuildEmojis({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Bulk create guild emojis.
  ///
  /// Creates several custom emojis in one request. Requires the CREATE_EXPRESSIONS permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/guilds/{guild_id}/emojis/bulk')
  Future<GuildEmojiBulkCreateResponse> bulkCreateGuildEmojis({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() required GuildEmojiBulkCreateRequest body,
  });

  /// Clone guild emoji.
  ///
  /// Copies an existing custom emoji into this guild. Requires the CREATE_EXPRESSIONS permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/guilds/{guild_id}/emojis/clone')
  Future<GuildEmojiResponse> cloneGuildEmoji({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() required GuildEmojiCloneRequest body,
  });

  /// Update guild emoji.
  ///
  /// Updates the name of a custom emoji. Requires the MANAGE_EXPRESSIONS permission for emojis made by others.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [emojiId] - The ID of the emoji.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/guilds/{guild_id}/emojis/{emoji_id}')
  Future<GuildEmojiResponse> updateGuildEmoji({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('emoji_id') required SnowflakeType emojiId,
    @Body() required GuildEmojiUpdateRequest body,
  });

  /// Delete guild emoji.
  ///
  /// Deletes a custom emoji from the guild. Requires the MANAGE_EXPRESSIONS permission for emojis made by others.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [emojiId] - The ID of the emoji.
  ///
  /// [purge] - Whether to also purge the asset from storage.
  @DELETE('/guilds/{guild_id}/emojis/{emoji_id}')
  Future<void> deleteGuildEmoji({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('emoji_id') required SnowflakeType emojiId,
    @Query('purge') String? purge = 'false',
  });

  /// List guild members.
  ///
  /// Lists the members of a guild with pagination.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [limit] - Maximum number of members to return (1-1000, default 1).
  ///
  /// [after] - Get members after this user ID for pagination.
  @GET('/guilds/{guild_id}/members')
  Future<GuildMemberListResponse> listGuildMembers({
    @Path('guild_id') required SnowflakeType guildId,
    @Query('after') SnowflakeType? after,
    @Query('limit') int? limit = 1,
  });

  /// Search guild members.
  ///
  /// Searches and filters the members of a guild.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/guilds/{guild_id}/members-search')
  Future<GuildMemberSearchResponse> searchGuildMembers({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() GuildMemberSearchRequest? body,
  });

  /// Get current user guild member.
  ///
  /// Returns the current user's member record in a guild.
  ///
  /// [guildId] - The ID of the guild.
  @GET('/guilds/{guild_id}/members/@me')
  Future<GuildMemberResponse> getCurrentGuildMember({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Update current user guild member.
  ///
  /// Updates the current user's member settings in a guild, such as the nickname.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/guilds/{guild_id}/members/@me')
  Future<GuildMemberResponse> updateCurrentGuildMember({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() MyGuildMemberUpdateRequest? body,
  });

  /// Add role to current guild member.
  ///
  /// Adds a self-assignable role to the current member. Fails with MISSING_PERMISSIONS for other roles unless you have MANAGE_ROLES.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [roleId] - The ID of the role.
  @PUT('/guilds/{guild_id}/members/@me/roles/{role_id}')
  Future<void> addCurrentGuildMemberRole({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('role_id') required SnowflakeType roleId,
  });

  /// Remove role from current guild member.
  ///
  /// Removes a self-assignable role from the current member. Removing a role that is in any self-assignable role section always works, also when the member can't use that section anymore. Fails with MISSING_PERMISSIONS for other roles unless you have MANAGE_ROLES.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [roleId] - The ID of the role.
  @DELETE('/guilds/{guild_id}/members/@me/roles/{role_id}')
  Future<void> removeCurrentGuildMemberRole({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('role_id') required SnowflakeType roleId,
  });

  /// Get guild member by user ID.
  ///
  /// Returns a guild member by user ID.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [userId] - The ID of the user.
  @GET('/guilds/{guild_id}/members/{user_id}')
  Future<GuildMemberResponse> getGuildMember({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('user_id') required SnowflakeType userId,
  });

  /// Update guild member.
  ///
  /// Updates a guild member, such as the nickname, roles or voice state.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [userId] - The ID of the user.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/guilds/{guild_id}/members/{user_id}')
  Future<GuildMemberResponse> updateGuildMember({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('user_id') required SnowflakeType userId,
    @Body() GuildMemberUpdateRequest? body,
  });

  /// Remove guild member.
  ///
  /// Removes a member from a guild. Requires the KICK_MEMBERS permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [userId] - The ID of the user.
  @DELETE('/guilds/{guild_id}/members/{user_id}')
  Future<void> removeGuildMember({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('user_id') required SnowflakeType userId,
  });

  /// Add role to guild member.
  ///
  /// Adds a role to a guild member. Requires the MANAGE_ROLES permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [roleId] - The ID of the role.
  ///
  /// [userId] - The ID of the user.
  @PUT('/guilds/{guild_id}/members/{user_id}/roles/{role_id}')
  Future<void> addGuildMemberRole({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('role_id') required SnowflakeType roleId,
    @Path('user_id') required SnowflakeType userId,
  });

  /// Remove role from guild member.
  ///
  /// Removes a role from a guild member. Requires the MANAGE_ROLES permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [roleId] - The ID of the role.
  ///
  /// [userId] - The ID of the user.
  @DELETE('/guilds/{guild_id}/members/{user_id}/roles/{role_id}')
  Future<void> removeGuildMemberRole({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('role_id') required SnowflakeType roleId,
    @Path('user_id') required SnowflakeType userId,
  });

  /// List guild roles.
  ///
  /// Lists the roles of the guild. Bearer tokens require the guilds scope.
  ///
  /// [guildId] - The ID of the guild.
  @GET('/guilds/{guild_id}/roles')
  Future<GuildRoleListResponse> listGuildRoles({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Create guild role.
  ///
  /// Creates a new role in the guild. Requires the MANAGE_ROLES permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/guilds/{guild_id}/roles')
  Future<GuildRoleResponse> createGuildRole({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() required GuildRoleCreateRequest body,
  });

  /// Update role positions.
  ///
  /// Reorders the roles of the guild. Requires the MANAGE_ROLES permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/guilds/{guild_id}/roles')
  Future<void> updateGuildRolePositions({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() required GuildRolePositionsRequest body,
  });

  /// Update role hoist positions.
  ///
  /// Sets the display order of hoisted roles in the member list. Requires the MANAGE_ROLES permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/guilds/{guild_id}/roles/hoist-positions')
  Future<void> updateRoleHoistPositions({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() required GuildRoleHoistPositionsRequest body,
  });

  /// Reset role hoist positions.
  ///
  /// Clears the custom display order of hoisted roles. Requires the MANAGE_ROLES permission.
  ///
  /// [guildId] - The ID of the guild.
  @DELETE('/guilds/{guild_id}/roles/hoist-positions')
  Future<void> resetRoleHoistPositions({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Get role member counts.
  ///
  /// Returns how many members have each role, keyed by role ID. @everyone is left out. Counts can be up to 30 seconds old. Requires the MANAGE_ROLES permission.
  ///
  /// [guildId] - The ID of the guild.
  @GET('/guilds/{guild_id}/roles/member-counts')
  Future<GuildRoleMemberCountsResponse> getGuildRoleMemberCounts({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Update guild role.
  ///
  /// Updates the settings of a role. Requires the MANAGE_ROLES permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [roleId] - The ID of the role.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/guilds/{guild_id}/roles/{role_id}')
  Future<GuildRoleResponse> updateGuildRole({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('role_id') required SnowflakeType roleId,
    @Body() GuildRoleUpdateRequest? body,
  });

  /// Delete guild role.
  ///
  /// Deletes a role from the guild. Requires the MANAGE_ROLES permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [roleId] - The ID of the role.
  @DELETE('/guilds/{guild_id}/roles/{role_id}')
  Future<void> deleteGuildRole({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('role_id') required SnowflakeType roleId,
  });

  /// Update self-assignable role sections.
  ///
  /// Replaces the self-assignable role sections of the guild. Requires the MANAGE_GUILD and MANAGE_ROLES permissions, and either the SELF_ASSIGNABLE_ROLES feature on the guild or the self_assignable_roles experiment for the caller. Any role except @everyone can be in a section. Problems with single roles fail with INVALID_FORM_BODY and one error per role, for example SELF_ASSIGNABLE_ROLE_ABOVE_EDITOR for a role at or above the caller's highest role that the request adds or shows to more members.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @PUT('/guilds/{guild_id}/self-assignable-roles')
  Future<GuildSelfAssignableRoleSectionListResponse>
  updateGuildSelfAssignableRoles({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() required GuildSelfAssignableRoleSectionsUpdateRequest body,
  });

  /// Create guild sticker.
  ///
  /// Uploads a new sticker to the guild. Requires the CREATE_EXPRESSIONS permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/guilds/{guild_id}/stickers')
  Future<GuildStickerResponse> createGuildSticker({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() required GuildStickerCreateRequest body,
  });

  /// List guild stickers.
  ///
  /// Lists the custom stickers of the guild.
  ///
  /// [guildId] - The ID of the guild.
  @GET('/guilds/{guild_id}/stickers')
  Future<GuildStickerWithUserListResponse> listGuildStickers({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Bulk create guild stickers.
  ///
  /// Creates several stickers in one request. Requires the CREATE_EXPRESSIONS permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/guilds/{guild_id}/stickers/bulk')
  Future<GuildStickerBulkCreateResponse> bulkCreateGuildStickers({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() required GuildStickerBulkCreateRequest body,
  });

  /// Clone guild sticker.
  ///
  /// Copies an existing sticker into this guild. Requires the CREATE_EXPRESSIONS permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/guilds/{guild_id}/stickers/clone')
  Future<GuildStickerResponse> cloneGuildSticker({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() required GuildStickerCloneRequest body,
  });

  /// Update guild sticker.
  ///
  /// Updates the name, description or tags of a sticker. Requires the MANAGE_EXPRESSIONS permission for stickers made by others.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [stickerId] - The ID of the sticker.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/guilds/{guild_id}/stickers/{sticker_id}')
  Future<GuildStickerResponse> updateGuildSticker({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('sticker_id') required SnowflakeType stickerId,
    @Body() required GuildStickerUpdateRequest body,
  });

  /// Delete guild sticker.
  ///
  /// Deletes a sticker from the guild. Requires the MANAGE_EXPRESSIONS permission for stickers made by others.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [stickerId] - The ID of the sticker.
  ///
  /// [purge] - Whether to also purge the asset from storage.
  @DELETE('/guilds/{guild_id}/stickers/{sticker_id}')
  Future<void> deleteGuildSticker({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('sticker_id') required SnowflakeType stickerId,
    @Query('purge') String? purge = 'false',
  });

  /// Transfer guild ownership.
  ///
  /// Transfers guild ownership to another member. Requires guild ownership and sudo mode.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/guilds/{guild_id}/transfer-ownership')
  Future<GuildResponse> transferGuildOwnership({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() required GuildTransferOwnershipWithVerificationRequest body,
  });

  /// Get guild vanity URL.
  ///
  /// Returns the custom invite code of a guild.
  ///
  /// [guildId] - The ID of the guild.
  @GET('/guilds/{guild_id}/vanity-url')
  Future<GuildVanityUrlResponse> getGuildVanityUrl({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Update guild vanity URL.
  ///
  /// Sets or removes the custom invite code of a guild. Requires the MANAGE_GUILD permission.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/guilds/{guild_id}/vanity-url')
  Future<GuildVanityUrlUpdateResponse> updateGuildVanityUrl({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() GuildVanityUrlUpdateRequest? body,
  });

  /// Get current user voice state.
  ///
  /// Returns the current user's voice state in a guild.
  ///
  /// [guildId] - The ID of the guild.
  @GET('/guilds/{guild_id}/voice-states/@me')
  Future<VoiceStateResponse> getCurrentUserVoiceState({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Update current user voice state.
  ///
  /// Updates the current user's stage state, such as raising a hand or becoming a speaker.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/guilds/{guild_id}/voice-states/@me')
  Future<void> updateCurrentUserVoiceState({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() required VoiceStateUpdateSelfRequest body,
  });

  /// Get user voice state.
  ///
  /// Returns a member's voice state in a guild.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [userId] - The ID of the user.
  @GET('/guilds/{guild_id}/voice-states/{user_id}')
  Future<VoiceStateResponse> getUserVoiceState({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('user_id') required SnowflakeType userId,
  });

  /// Update user voice state.
  ///
  /// Invites a member to speak on a stage or moves a speaker to the audience.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [userId] - The ID of the user.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/guilds/{guild_id}/voice-states/{user_id}')
  Future<void> updateUserVoiceState({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('user_id') required SnowflakeType userId,
    @Body() required VoiceStateUpdateUserRequest body,
  });

  /// List current user guilds.
  ///
  /// Lists the guilds the current user is a member of. Bearer tokens require the guilds scope.
  ///
  /// [before] - Get guilds before this guild ID.
  ///
  /// [after] - Get guilds after this guild ID.
  ///
  /// [limit] - Maximum number of guilds to return (1-200).
  ///
  /// [withCounts] - Include approximate member and presence counts.
  @GET('/users/@me/guilds')
  Future<GuildListResponse> listGuilds({
    @Query('limit') int? limit = 200,
    @Query('with_counts') String? withCounts = 'false',
    @Query('before') SnowflakeType? before,
    @Query('after') SnowflakeType? after,
  });

  /// Leave guild.
  ///
  /// Removes the current user from a guild.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [deleteMessages] - Also delete every message the caller has authored in the guild before leaving.
  ///
  /// [body] - Name not received - field will be skipped.
  @DELETE('/users/@me/guilds/{guild_id}')
  Future<void> leaveGuild({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() SudoVerificationSchema? body,
    @Query('delete_messages') String? deleteMessages = 'false',
  });

  /// Bulk delete my messages in guild.
  ///
  /// Deletes all of the current user's messages in a guild. Requires sudo mode.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/guilds/{guild_id}/messages/bulk-delete-mine')
  Future<void> bulkDeleteMyMessagesInGuild({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() SudoVerificationSchema? body,
  });
}
