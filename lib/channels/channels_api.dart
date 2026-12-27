// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'dart:convert';

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/abort_multipart_attachment_upload_request.dart';
import '../models/active_threads_response.dart';
import '../models/allowed_mentions_request.dart';
import '../models/archived_threads_response.dart';
import '../models/bulk_delete_messages_request.dart';
import '../models/bulk_message_fetch_request.dart';
import '../models/bulk_message_fetch_response.dart';
import '../models/call_eligibility_response.dart';
import '../models/call_ring_body_schema.dart';
import '../models/call_update_body_schema.dart';
import '../models/channel_follow_request.dart';
import '../models/channel_follower_stats_response.dart';
import '../models/channel_pins_response.dart';
import '../models/channel_response.dart';
import '../models/channel_slowmode_state_response.dart';
import '../models/channel_update_request_body.dart';
import '../models/complete_multipart_attachment_upload_request.dart';
import '../models/complete_multipart_attachment_upload_response.dart';
import '../models/crosspost_source_response.dart';
import '../models/followed_channel_response.dart';
import '../models/forum_tag_request.dart';
import '../models/forum_tag_setting_schema.dart';
import '../models/int32_type.dart';
import '../models/message_ack_request.dart';
import '../models/message_content_request.dart';
import '../models/message_flags.dart';
import '../models/message_list_response.dart';
import '../models/message_nonce_request.dart';
import '../models/message_purge_response.dart';
import '../models/message_reference_request.dart';
import '../models/message_response_schema.dart';
import '../models/object0.dart';
import '../models/object1.dart';
import '../models/object2.dart';
import '../models/permission_overwrite_create_request.dart';
import '../models/poll_answer_voters_response.dart';
import '../models/poll_create_request.dart';
import '../models/poll_vote_request.dart';
import '../models/presigned_attachment_upload_request.dart';
import '../models/presigned_attachment_upload_response.dart';
import '../models/reaction_users_list_response.dart';
import '../models/reaction_users_page_response.dart';
import '../models/rich_embed_request.dart';
import '../models/rtc_region_list_response.dart';
import '../models/snowflake_type.dart';
import '../models/stage_instance_create_request.dart';
import '../models/stage_instance_response.dart';
import '../models/stage_instance_update_request.dart';
import '../models/start_forum_thread_response.dart';
import '../models/start_thread_from_message_request.dart';
import '../models/stream_preview_response.dart';
import '../models/stream_preview_upload_body_schema.dart';
import '../models/stream_preview_upload_url_body_schema.dart';
import '../models/stream_preview_upload_url_response_schema.dart';
import '../models/stream_update_body_schema.dart';
import '../models/sudo_verification_schema.dart';
import '../models/thread_channel_response.dart';
import '../models/thread_member_list_response.dart';
import '../models/thread_member_response.dart';
import '../models/thread_member_settings_request.dart';
import '../models/thread_post_data_request.dart';
import '../models/thread_post_data_response.dart';
import '../models/thread_search_result.dart';
import '../models/thread_search_sort_by_schema.dart';
import '../models/thread_search_sort_order_schema.dart';
import '../models/typing_cooldown_response.dart';
import '../models/with_saved_query_type.dart';

part 'channels_api.g.dart';

@RestApi()
abstract class ChannelsApi {
  factory ChannelsApi(Dio dio, {String? baseUrl}) = _ChannelsApi;

  /// List messages from multiple channels.
  ///
  /// Lists messages from several channels in one request.
  ///
  /// [withSaved] - Whether to include the saved field on each returned message, telling if the current user saved it. Ignored for bots.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/channels/messages/bulk')
  Future<BulkMessageFetchResponse> bulkListChannelMessages({
    @Body() required BulkMessageFetchRequest body,
    @Query('with_saved') WithSavedQueryType? withSaved,
  });

  /// Fetch a channel.
  ///
  /// Returns a channel the current user can view.
  ///
  /// [channelId] - The ID of the channel.
  @GET('/channels/{channel_id}')
  Future<ChannelResponse> getChannel({
    @Path('channel_id') required SnowflakeType channelId,
  });

  /// Update channel settings.
  ///
  /// Updates the settings of a channel.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/channels/{channel_id}')
  Future<ChannelResponse> updateChannel({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() ChannelUpdateRequestBody? body,
  });

  /// Delete a channel.
  ///
  /// Deletes a channel and its content.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [silent] - Whether to suppress the system message when leaving a group DM.
  ///
  /// [deleteMessages] - When leaving a group DM, also delete all messages the caller has sent in the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @DELETE('/channels/{channel_id}')
  Future<void> deleteChannel({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() SudoVerificationSchema? body,
    @Query('silent') String? silent = 'false',
    @Query('delete_messages') String? deleteMessages = 'false',
  });

  /// Request presigned attachment upload URLs.
  ///
  /// Returns presigned URLs for uploading message attachments.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/channels/{channel_id}/attachments')
  Future<PresignedAttachmentUploadResponse>
  requestPresignedMessageAttachmentUploads({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() required PresignedAttachmentUploadRequest body,
  });

  /// Abort multipart attachment uploads.
  ///
  /// Cancels multipart attachment uploads and discards their uploaded parts.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/channels/{channel_id}/attachments/abort')
  Future<void> abortMultipartMessageAttachmentUploads({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() required AbortMultipartAttachmentUploadRequest body,
  });

  /// Finalize multipart attachment uploads.
  ///
  /// Completes multipart attachment uploads so they can be attached to a message.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/channels/{channel_id}/attachments/complete')
  Future<CompleteMultipartAttachmentUploadResponse>
  completeMultipartMessageAttachmentUploads({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() required CompleteMultipartAttachmentUploadRequest body,
  });

  /// Get call eligibility status.
  ///
  /// Checks whether a call can start in a channel and whether one is active.
  ///
  /// [channelId] - The ID of the channel.
  @GET('/channels/{channel_id}/call')
  Future<CallEligibilityResponse> getCallEligibility({
    @Path('channel_id') required SnowflakeType channelId,
  });

  /// Update call region.
  ///
  /// Changes the voice region of an active call.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/channels/{channel_id}/call')
  Future<void> updateCallRegion({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() CallUpdateBodySchema? body,
  });

  /// End call session.
  ///
  /// Ends the active call in a channel.
  ///
  /// [channelId] - The ID of the channel.
  @POST('/channels/{channel_id}/call/end')
  Future<void> endCall({@Path('channel_id') required SnowflakeType channelId});

  /// Ring call recipients.
  ///
  /// Rings users for a call in a channel.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/channels/{channel_id}/call/ring')
  Future<void> ringCallRecipients({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() CallRingBodySchema? body,
  });

  /// Stop ringing call recipients.
  ///
  /// Stops ringing users for a call.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/channels/{channel_id}/call/stop-ringing')
  Future<void> stopRingingCallRecipients({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() CallRingBodySchema? body,
  });

  /// Get announcement channel follower stats.
  ///
  /// Returns how many channels and guilds follow an announcement channel.
  ///
  /// [channelId] - The ID of the channel.
  @GET('/channels/{channel_id}/follower-stats')
  Future<ChannelFollowerStatsResponse> getChannelFollowerStats({
    @Path('channel_id') required SnowflakeType channelId,
  });

  /// Follow an announcement channel.
  ///
  /// Follows an announcement channel into a text channel through a webhook. Requires the MANAGE_WEBHOOKS permission.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/channels/{channel_id}/followers')
  Future<FollowedChannelResponse> followChannel({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() required ChannelFollowRequest body,
  });

  /// List messages in a channel.
  ///
  /// Lists messages in a channel, newest first.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [limit] - Number of messages to return (1-100, default 50).
  ///
  /// [before] - Get messages before this message ID.
  ///
  /// [after] - Get messages after this message ID.
  ///
  /// [around] - Get messages around this message ID.
  ///
  /// [withSaved] - Whether to include the saved field on each returned message, telling if the current user saved it. Ignored for bots.
  @GET('/channels/{channel_id}/messages')
  Future<MessageListResponse> listMessages({
    @Path('channel_id') required SnowflakeType channelId,
    @Query('before') SnowflakeType? before,
    @Query('after') SnowflakeType? after,
    @Query('around') SnowflakeType? around,
    @Query('with_saved') WithSavedQueryType? withSaved,
    @Query('limit') String? limit = '50',
  });

  /// Send a message.
  ///
  /// Sends a message to a channel.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [content] - Name not received - field will be skipped.
  /// Name not received - field will be skipped.
  ///
  /// [embeds] - Array of embed objects to include in the message.
  /// Name not received - field will be skipped.
  ///
  /// [poll] - Name not received - field will be skipped.
  /// Name not received - field will be skipped.
  ///
  /// [attachments] - Array of attachment objects.
  /// Name not received - field will be skipped.
  ///
  /// [messageReference] - Name not received - field will be skipped.
  /// Name not received - field will be skipped.
  ///
  /// [allowedMentions] - Name not received - field will be skipped.
  /// Name not received - field will be skipped.
  ///
  /// [flags] - Message flags bitfield.
  /// Name not received - field will be skipped.
  ///
  /// [nonce] - Name not received - field will be skipped.
  ///
  /// [favoriteMemeId] - Name not received - field will be skipped.
  /// Name not received - field will be skipped.
  ///
  /// [favoriteItemId] - Name not received - field will be skipped.
  /// Name not received - field will be skipped.
  ///
  /// [stickerIds] - Name not received - field will be skipped.
  /// Name not received - field will be skipped.
  ///
  /// [tts] - Whether this is a text-to-speech message.
  /// Name not received - field will be skipped.
  @MultiPart()
  @POST('/channels/{channel_id}/messages')
  Future<MessageResponseSchema> sendMessage({
    @Path('channel_id') required SnowflakeType channelId,
    @Part(name: 'flags') MessageFlags? flags = 0,
    @Part(name: 'content') MessageContentRequest? content,
    @Part(name: 'embeds') List<RichEmbedRequest>? embeds,
    @Part(name: 'poll') PollCreateRequest? poll,
    @Part(name: 'attachments') List<Object0>? attachments,
    @Part(name: 'message_reference') MessageReferenceRequest? messageReference,
    @Part(name: 'allowed_mentions') AllowedMentionsRequest? allowedMentions,
    @Part(name: 'nonce') MessageNonceRequest? nonce,
    @Part(name: 'favorite_meme_id') SnowflakeType? favoriteMemeId,
    @Part(name: 'favorite_item_id') SnowflakeType? favoriteItemId,
    @Part(name: 'sticker_ids') List<SnowflakeType>? stickerIds,
    @Part(name: 'tts') bool? tts,
  });

  /// Clear channel read state.
  ///
  /// Deprecated and has no effect.
  ///
  /// [channelId] - The ID of the channel.
  @Deprecated('This method is marked as deprecated')
  @DELETE('/channels/{channel_id}/messages/ack')
  Future<void> clearChannelReadState({
    @Path('channel_id') required SnowflakeType channelId,
  });

  /// Bulk delete messages.
  ///
  /// Deletes several messages in a channel at once.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/channels/{channel_id}/messages/bulk-delete')
  Future<void> bulkDeleteMessages({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() required BulkDeleteMessagesRequest body,
  });

  /// Bulk delete my messages in channel.
  ///
  /// Deletes every message the current user sent in a channel and its threads.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/channels/{channel_id}/messages/bulk-delete-mine')
  Future<void> bulkDeleteMyMessagesInChannel({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() SudoVerificationSchema? body,
  });

  /// List pinned messages.
  ///
  /// Lists the pinned messages in a channel.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [limit] - Maximum number of pinned messages to return (1-50).
  ///
  /// [before] - Get pinned messages before this timestamp.
  ///
  /// [withSaved] - Whether to include the saved field on each returned message, telling if the current user saved it. Ignored for bots.
  @GET('/channels/{channel_id}/messages/pins')
  Future<ChannelPinsResponse> listPinnedMessages({
    @Path('channel_id') required SnowflakeType channelId,
    @Query('limit') int? limit,
    @Query('before') String? before,
    @Query('with_saved') WithSavedQueryType? withSaved,
  });

  /// Purge all messages in personal notes.
  ///
  /// Deletes every message in the current user's personal notes.
  ///
  /// [channelId] - The ID of the channel.
  @POST('/channels/{channel_id}/messages/purge')
  Future<MessagePurgeResponse> purgePersonalNotesMessages({
    @Path('channel_id') required SnowflakeType channelId,
  });

  /// Fetch a message.
  ///
  /// Returns a single message in a channel.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  ///
  /// [withSaved] - Whether to include the saved field on each returned message, telling if the current user saved it. Ignored for bots.
  @GET('/channels/{channel_id}/messages/{message_id}')
  Future<MessageResponseSchema> getMessage({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
    @Query('with_saved') WithSavedQueryType? withSaved,
  });

  /// Edit a message.
  ///
  /// Edits an existing message.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  ///
  /// [content] - Name not received - field will be skipped.
  /// Name not received - field will be skipped.
  ///
  /// [embeds] - Array of embed objects to include in the message.
  /// Name not received - field will be skipped.
  ///
  /// [allowedMentions] - Name not received - field will be skipped.
  /// Name not received - field will be skipped.
  ///
  /// [flags] - Message flags bitfield.
  /// Name not received - field will be skipped.
  ///
  /// [attachments] - Array of attachment objects to keep or add.
  /// Name not received - field will be skipped.
  ///
  /// [messageSnapshots] - Per-snapshot edits aligned by index with the existing snapshots. Currently supports updating attachment metadata (title/description).
  /// Name not received - field will be skipped.
  @MultiPart()
  @PATCH('/channels/{channel_id}/messages/{message_id}')
  Future<MessageResponseSchema> editMessage({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
    @Part(name: 'content') MessageContentRequest? content,
    @Part(name: 'embeds') List<RichEmbedRequest>? embeds,
    @Part(name: 'allowed_mentions') AllowedMentionsRequest? allowedMentions,
    @Part(name: 'flags') MessageFlags? flags,
    @Part(name: 'attachments') List<Object1>? attachments,
    @Part(name: 'message_snapshots') List<Object2>? messageSnapshots,
  });

  /// Delete a message.
  ///
  /// Deletes a message.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  @DELETE('/channels/{channel_id}/messages/{message_id}')
  Future<void> deleteMessage({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
  });

  /// Acknowledge a message.
  ///
  /// Marks a message as read for the current user.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/channels/{channel_id}/messages/{message_id}/ack')
  Future<void> acknowledgeMessage({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
    @Body() MessageAckRequest? body,
  });

  /// Delete a message attachment.
  ///
  /// Removes an attachment from a message without deleting the message.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  ///
  /// [attachmentId] - The ID of the attachment.
  @DELETE(
    '/channels/{channel_id}/messages/{message_id}/attachments/{attachment_id}',
  )
  Future<void> deleteMessageAttachment({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
    @Path('attachment_id') required SnowflakeType attachmentId,
  });

  /// Publish a message to following channels.
  ///
  /// Publishes an announcement channel message to every channel that follows it.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  @POST('/channels/{channel_id}/messages/{message_id}/crosspost')
  Future<MessageResponseSchema> crosspostMessage({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
  });

  /// Get the source community of a published message copy.
  ///
  /// Returns the guild a published message copy came from.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  @GET('/channels/{channel_id}/messages/{message_id}/crosspost-source')
  Future<CrosspostSourceResponse> getMessageCrosspostSource({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
  });

  /// Remove all reactions from message.
  ///
  /// Removes every reaction from a message.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  @DELETE('/channels/{channel_id}/messages/{message_id}/reactions')
  Future<void> removeAllReactions({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
  });

  /// List users who reacted with emoji.
  ///
  /// Lists the users who reacted to a message with an emoji.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  ///
  /// [emoji] - The emoji identifier.
  ///
  /// [limit] - Maximum number of users to return (1-100).
  ///
  /// [after] - Get users after this user ID.
  @GET('/channels/{channel_id}/messages/{message_id}/reactions/{emoji}')
  Future<ReactionUsersListResponse> listReactionUsers({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
    @Path('emoji') required String emoji,
    @Query('limit') int? limit,
    @Query('after') SnowflakeType? after,
  });

  /// Remove all reactions with emoji.
  ///
  /// Removes every reaction with an emoji from a message.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  ///
  /// [emoji] - The emoji identifier.
  @DELETE('/channels/{channel_id}/messages/{message_id}/reactions/{emoji}')
  Future<void> removeAllReactionsForEmoji({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
    @Path('emoji') required String emoji,
  });

  /// Add reaction to message.
  ///
  /// Adds an emoji reaction to a message.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  ///
  /// [emoji] - The emoji identifier.
  ///
  /// [sessionId] - The session ID for synchronization.
  @PUT('/channels/{channel_id}/messages/{message_id}/reactions/{emoji}/@me')
  Future<void> addReaction({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
    @Path('emoji') required String emoji,
    @Query('session_id') String? sessionId,
  });

  /// Remove own reaction from message.
  ///
  /// Removes the current user's emoji reaction from a message.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  ///
  /// [emoji] - The emoji identifier.
  ///
  /// [sessionId] - The session ID for synchronization.
  @DELETE('/channels/{channel_id}/messages/{message_id}/reactions/{emoji}/@me')
  Future<void> removeOwnReaction({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
    @Path('emoji') required String emoji,
    @Query('session_id') String? sessionId,
  });

  /// List users who reacted with emoji.
  ///
  /// Lists the users who reacted to a message with an emoji, with a pagination cursor.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  ///
  /// [emoji] - The emoji identifier.
  ///
  /// [limit] - Maximum number of users to return (1-100).
  ///
  /// [after] - Get users after this user ID.
  @GET('/channels/{channel_id}/messages/{message_id}/reactions/{emoji}/users')
  Future<ReactionUsersPageResponse> listReactionUsersV2({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
    @Path('emoji') required String emoji,
    @Query('limit') int? limit,
    @Query('after') SnowflakeType? after,
  });

  /// Remove reaction from message.
  ///
  /// Removes another user's emoji reaction from a message.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  ///
  /// [emoji] - The emoji identifier.
  ///
  /// [targetId] - The ID of the target user.
  ///
  /// [sessionId] - The session ID for synchronization.
  @DELETE(
    '/channels/{channel_id}/messages/{message_id}/reactions/{emoji}/{target_id}',
  )
  Future<void> removeReaction({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
    @Path('emoji') required String emoji,
    @Path('target_id') required SnowflakeType targetId,
    @Query('session_id') String? sessionId,
  });

  /// Start a thread from a message.
  ///
  /// Creates a public thread from an existing message.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/channels/{channel_id}/messages/{message_id}/threads')
  Future<ThreadChannelResponse> startThreadFromMessage({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
    @Body() required StartThreadFromMessageRequest body,
  });

  /// Set permission overwrite for channel.
  ///
  /// Creates or updates a permission overwrite for a role or user in a channel.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [overwriteId] - The ID of the permission overwrite.
  ///
  /// [body] - Name not received - field will be skipped.
  @PUT('/channels/{channel_id}/permissions/{overwrite_id}')
  Future<void> setChannelPermissionOverwrite({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('overwrite_id') required SnowflakeType overwriteId,
    @Body() required PermissionOverwriteCreateRequest body,
  });

  /// Delete permission overwrite.
  ///
  /// Deletes a permission overwrite from a channel.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [overwriteId] - The ID of the permission overwrite.
  @DELETE('/channels/{channel_id}/permissions/{overwrite_id}')
  Future<void> deleteChannelPermissionOverwrite({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('overwrite_id') required SnowflakeType overwriteId,
  });

  /// Acknowledge new pin notifications.
  ///
  /// Marks the pins in a channel as seen.
  ///
  /// [channelId] - The ID of the channel.
  @POST('/channels/{channel_id}/pins/ack')
  Future<void> acknowledgePins({
    @Path('channel_id') required SnowflakeType channelId,
  });

  /// Pin a message.
  ///
  /// Pins a message in a channel.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  @PUT('/channels/{channel_id}/pins/{message_id}')
  Future<void> pinMessage({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
  });

  /// Unpin a message.
  ///
  /// Unpins a message in a channel.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  @DELETE('/channels/{channel_id}/pins/{message_id}')
  Future<void> unpinMessage({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
  });

  /// Vote on a poll.
  ///
  /// Replaces your votes on a poll. An empty list removes them.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  ///
  /// [sessionId] - The session ID for synchronization.
  ///
  /// [body] - Name not received - field will be skipped.
  @PUT('/channels/{channel_id}/polls/{message_id}/answers/@me')
  Future<void> setPollVotes({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
    @Body() required PollVoteRequest body,
    @Query('session_id') String? sessionId,
  });

  /// List voters for a poll answer.
  ///
  /// Returns the users who voted for a poll answer. It fails with MISSING_PERMISSIONS while results_visibility hides the counts from you. On an anonymous poll it works only when moderators_see_votes is true and you have SEE_VOTES_ON_ANONYMOUS_POLLS in the channel, and fails with MISSING_PERMISSIONS for everyone else.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  ///
  /// [answerId] - The ID of the poll answer.
  ///
  /// [limit] - Maximum number of users to return (1-100).
  ///
  /// [after] - Get users after this user ID.
  @GET('/channels/{channel_id}/polls/{message_id}/answers/{answer_id}')
  Future<PollAnswerVotersResponse> listPollAnswerVoters({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
    @Path('answer_id') required Int32Type answerId,
    @Query('limit') int? limit,
    @Query('after') SnowflakeType? after,
  });

  /// End a poll now.
  ///
  /// Ends a poll you sent before it expires.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [messageId] - The ID of the message.
  @POST('/channels/{channel_id}/polls/{message_id}/expire')
  Future<MessageResponseSchema> endPoll({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('message_id') required SnowflakeType messageId,
  });

  /// Get forum post data.
  ///
  /// Returns the owner and first message of forum posts. Requires the READ_MESSAGE_HISTORY permission.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [withSaved] - Whether to include the saved field on each returned message, telling if the current user saved it. Ignored for bots.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/channels/{channel_id}/post-data')
  Future<ThreadPostDataResponse> getChannelPostData({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() required ThreadPostDataRequest body,
    @Query('with_saved') WithSavedQueryType? withSaved,
  });

  /// Add recipient to group DM.
  ///
  /// Adds a user to a group direct message.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [userId] - The ID of the user.
  @PUT('/channels/{channel_id}/recipients/{user_id}')
  Future<void> addGroupDmRecipient({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('user_id') required SnowflakeType userId,
  });

  /// Remove recipient from group DM.
  ///
  /// Removes a user from a group direct message.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [userId] - The ID of the user.
  ///
  /// [silent] - Whether to suppress the system message when leaving a group DM.
  ///
  /// [deleteMessages] - When leaving a group DM, also delete all messages the caller has sent in the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @DELETE('/channels/{channel_id}/recipients/{user_id}')
  Future<void> removeGroupDmRecipient({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('user_id') required SnowflakeType userId,
    @Body() SudoVerificationSchema? body,
    @Query('silent') String? silent = 'false',
    @Query('delete_messages') String? deleteMessages = 'false',
  });

  /// List RTC regions.
  ///
  /// Lists the voice and video regions available for a channel.
  ///
  /// [channelId] - The ID of the channel.
  @GET('/channels/{channel_id}/rtc-regions')
  Future<RtcRegionListResponse> listRtcRegions({
    @Path('channel_id') required SnowflakeType channelId,
  });

  /// Fetch slowmode state.
  ///
  /// Returns the slowmode state of the current user in a channel.
  ///
  /// [channelId] - The ID of the channel.
  @GET('/channels/{channel_id}/slowmode')
  Future<ChannelSlowmodeStateResponse> getChannelSlowmodeState({
    @Path('channel_id') required SnowflakeType channelId,
  });

  /// Create a forum tag.
  ///
  /// Adds a tag to a forum or media channel. Requires the MANAGE_CHANNELS permission.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/channels/{channel_id}/tags')
  Future<ChannelResponse> createForumTag({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() required ForumTagRequest body,
  });

  /// Update a forum tag.
  ///
  /// Updates a tag of a forum or media channel. Requires the MANAGE_CHANNELS permission.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [tagId] - The ID of the forum tag.
  ///
  /// [body] - Name not received - field will be skipped.
  @PUT('/channels/{channel_id}/tags/{tag_id}')
  Future<ChannelResponse> updateForumTag({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('tag_id') required SnowflakeType tagId,
    @Body() required ForumTagRequest body,
  });

  /// Delete a forum tag.
  ///
  /// Removes a tag from a forum or media channel. Requires the MANAGE_CHANNELS permission.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [tagId] - The ID of the forum tag.
  @DELETE('/channels/{channel_id}/tags/{tag_id}')
  Future<ChannelResponse> deleteForumTag({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('tag_id') required SnowflakeType tagId,
  });

  /// List thread members.
  ///
  /// Lists the members of a thread.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [withMember] - Whether to include a guild member object for each thread member.
  ///
  /// [after] - Get thread members after this user ID.
  ///
  /// [limit] - Max number of thread members to return (1-100, default 100).
  @GET('/channels/{channel_id}/thread-members')
  Future<ThreadMemberListResponse> listThreadMembers({
    @Path('channel_id') required SnowflakeType channelId,
    @Query('after') SnowflakeType? after,
    @Query('with_member') String? withMember = 'false',
    @Query('limit') String? limit = '100',
  });

  /// Join a thread.
  ///
  /// Adds the current user to a thread.
  ///
  /// [channelId] - The ID of the channel.
  @PUT('/channels/{channel_id}/thread-members/@me')
  Future<void> joinThread({
    @Path('channel_id') required SnowflakeType channelId,
  });

  /// Leave a thread.
  ///
  /// Removes the current user from a thread.
  ///
  /// [channelId] - The ID of the channel.
  @DELETE('/channels/{channel_id}/thread-members/@me')
  Future<void> leaveThread({
    @Path('channel_id') required SnowflakeType channelId,
  });

  /// Update thread settings.
  ///
  /// Updates the current user's notification settings for a thread.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/channels/{channel_id}/thread-members/@me/settings')
  Future<ThreadMemberResponse?> updateThreadMemberSettings({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() ThreadMemberSettingsRequest? body,
  });

  /// Get a thread member.
  ///
  /// Returns a member of a thread.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [userId] - The ID of the user.
  ///
  /// [withMember] - Whether to include a guild member object for the thread member.
  @GET('/channels/{channel_id}/thread-members/{user_id}')
  Future<ThreadMemberResponse> getThreadMember({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('user_id') required SnowflakeType userId,
    @Query('with_member') String? withMember = 'false',
  });

  /// Add a thread member.
  ///
  /// Adds a guild member to a thread. Requires the SEND_MESSAGES_IN_THREADS permission.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [userId] - The ID of the user.
  @PUT('/channels/{channel_id}/thread-members/{user_id}')
  Future<void> addThreadMember({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('user_id') required SnowflakeType userId,
  });

  /// Remove a thread member.
  ///
  /// Removes a member from a thread. Requires the MANAGE_THREADS permission unless the caller created the private thread.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [userId] - The ID of the user.
  @DELETE('/channels/{channel_id}/thread-members/{user_id}')
  Future<void> removeThreadMember({
    @Path('channel_id') required SnowflakeType channelId,
    @Path('user_id') required SnowflakeType userId,
  });

  /// Start a thread.
  ///
  /// Creates a thread, or a post in a forum or media channel.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [payloadJson] - The JSON-encoded request body.
  /// Name not received - field will be skipped.
  ///
  /// [files0] - A file for the first message of a post, referenced by attachment id 0. Further files go in files[1], files[2] and so on.
  /// Name not received - field will be skipped.
  @MultiPart()
  @POST('/channels/{channel_id}/threads')
  Future<StartForumThreadResponse> startThread({
    @Path('channel_id') required SnowflakeType channelId,
    @Part(name: 'payload_json') required String payloadJson,
    @Part(name: 'files[0]') MultipartFile? files0,
  });

  /// List private archived threads.
  ///
  /// Lists the archived private threads of a channel. Requires the READ_MESSAGE_HISTORY and MANAGE_THREADS permissions.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [before] - Get threads archived before this timestamp.
  ///
  /// [limit] - Max number of threads to return (2-100, default 50).
  @GET('/channels/{channel_id}/threads/archived/private')
  Future<ArchivedThreadsResponse> listPrivateArchivedThreads({
    @Path('channel_id') required SnowflakeType channelId,
    @Query('limit') String? limit = '50',
    @Query('before') String? before,
  });

  /// List public archived threads.
  ///
  /// Lists the archived public threads of a channel. Requires the READ_MESSAGE_HISTORY permission.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [before] - Get threads archived before this timestamp.
  ///
  /// [limit] - Max number of threads to return (2-100, default 50).
  @GET('/channels/{channel_id}/threads/archived/public')
  Future<ArchivedThreadsResponse> listPublicArchivedThreads({
    @Path('channel_id') required SnowflakeType channelId,
    @Query('limit') String? limit = '50',
    @Query('before') String? before,
  });

  /// Search threads.
  ///
  /// Searches the threads of a channel. Requires the READ_MESSAGE_HISTORY permission.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [name] - Text to look for in thread names (max 100 characters).
  ///
  /// [slop] - Accepted for compatibility and ignored (max 100, default 2).
  ///
  /// [tag] - Tag IDs to filter by (max 20).
  ///
  /// [tagSetting] - How posts are filtered when searching by several tags.
  ///
  /// [archived] - Whether to return only archived or only active threads (default both).
  ///
  /// [sortBy] - The sorting algorithm to use.
  ///
  /// [sortOrder] - The direction to sort.
  ///
  /// [limit] - Max number of threads to return (1-25, default 25).
  ///
  /// [offset] - Number of threads to skip (max 9975).
  ///
  /// [maxId] - Get threads before this thread ID.
  ///
  /// [minId] - Get threads after this thread ID.
  ///
  /// [withSaved] - Whether to include the saved field on each returned message, telling if the current user saved it. Ignored for bots.
  @GET('/channels/{channel_id}/threads/search')
  Future<ThreadSearchResult> searchThreads({
    @Path('channel_id') required SnowflakeType channelId,
    @Query('slop') String? slop = '2',
    @Query('sort_by')
    ThreadSearchSortBySchema? sortBy = ThreadSearchSortBySchema.lastMessageTime,
    @Query('sort_order')
    ThreadSearchSortOrderSchema? sortOrder = ThreadSearchSortOrderSchema.desc,
    @Query('limit') String? limit = '25',
    @Query('offset') String? offset = '0',
    @Query('name') String? name,
    @Query('tag') List<SnowflakeType>? tag,
    @Query('tag_setting') ForumTagSettingSchema? tagSetting,
    @Query('archived') String? archived,
    @Query('max_id') SnowflakeType? maxId,
    @Query('min_id') SnowflakeType? minId,
    @Query('with_saved') WithSavedQueryType? withSaved,
  });

  /// Indicate typing activity.
  ///
  /// Shows other users in the channel that the current user is typing.
  ///
  /// [channelId] - The ID of the channel.
  @POST('/channels/{channel_id}/typing')
  Future<TypingCooldownResponse?> indicateTyping({
    @Path('channel_id') required SnowflakeType channelId,
  });

  /// List joined private archived threads.
  ///
  /// Lists the archived private threads the current user joined. Requires the READ_MESSAGE_HISTORY permission.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [before] - Get threads before this thread ID.
  ///
  /// [limit] - Max number of threads to return (2-100, default 50).
  @GET('/channels/{channel_id}/users/@me/threads/archived/private')
  Future<ArchivedThreadsResponse> listJoinedPrivateArchivedThreads({
    @Path('channel_id') required SnowflakeType channelId,
    @Query('limit') String? limit = '50',
    @Query('before') SnowflakeType? before,
  });

  /// List active guild threads.
  ///
  /// Lists the active threads in the guild that the bot can view.
  ///
  /// [guildId] - The ID of the guild.
  @GET('/guilds/{guild_id}/threads/active')
  Future<ActiveThreadsResponse> listGuildActiveThreads({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Start a stage.
  ///
  /// Starts a stage in a stage channel. Requires stage moderator permissions.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/stage-instances')
  Future<StageInstanceResponse> createStageInstance({
    @Body() required StageInstanceCreateRequest body,
  });

  /// Get a stage.
  ///
  /// Returns the live stage in a stage channel.
  ///
  /// [channelId] - The ID of the channel.
  @GET('/stage-instances/{channel_id}')
  Future<StageInstanceResponse> getStageInstance({
    @Path('channel_id') required SnowflakeType channelId,
  });

  /// Update a stage.
  ///
  /// Updates the topic of a live stage. Requires stage moderator permissions.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/stage-instances/{channel_id}')
  Future<StageInstanceResponse> updateStageInstance({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() StageInstanceUpdateRequest? body,
  });

  /// End a stage.
  ///
  /// Ends a live stage. Requires stage moderator permissions.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [disconnectAll] - Fluxer extension. Also disconnects everyone in the stage.
  @DELETE('/stage-instances/{channel_id}')
  Future<void> deleteStageInstance({
    @Path('channel_id') required SnowflakeType channelId,
    @Query('disconnect_all') String? disconnectAll = 'false',
  });

  /// Get stream preview image.
  ///
  /// Returns the current preview image of a stream. The preview of an end-to-end encrypted stream is sealed with the call's group keys and is only returned when the Accept header lists application/vnd.fluxer.stream-preview.
  ///
  /// [streamKey] - The stream key.
  @GET('/streams/{stream_key}/preview')
  Future<StreamPreviewResponse> getStreamPreview({
    @Path('stream_key') required String streamKey,
  });

  /// Upload stream preview image.
  ///
  /// Uploads a preview image for a stream.
  ///
  /// [streamKey] - The stream key.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/streams/{stream_key}/preview')
  Future<void> uploadStreamPreview({
    @Path('stream_key') required String streamKey,
    @Body() required StreamPreviewUploadBodySchema body,
  });

  /// Delete stream preview image.
  ///
  /// Removes the preview image of a stream.
  ///
  /// [streamKey] - The stream key.
  @DELETE('/streams/{stream_key}/preview')
  Future<void> deleteStreamPreview({
    @Path('stream_key') required String streamKey,
  });

  /// Create stream preview upload URL.
  ///
  /// Creates an upload URL for the preview image of a stream.
  ///
  /// [streamKey] - The stream key.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/streams/{stream_key}/preview/upload-url')
  Future<StreamPreviewUploadUrlResponseSchema> createStreamPreviewUploadUrl({
    @Path('stream_key') required String streamKey,
    @Body() required StreamPreviewUploadUrlBodySchema body,
  });

  /// Update stream region.
  ///
  /// Changes the media server region of an active stream.
  ///
  /// [streamKey] - The stream key.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/streams/{stream_key}/stream')
  Future<void> updateStreamRegion({
    @Path('stream_key') required String streamKey,
    @Body() StreamUpdateBodySchema? body,
  });
}
