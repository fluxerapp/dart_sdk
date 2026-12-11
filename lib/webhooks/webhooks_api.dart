// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'dart:convert';

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/allowed_mentions_request.dart';
import '../models/git_hub_webhook.dart';
import '../models/instatus_webhook.dart';
import '../models/libredesk_webhook.dart';
import '../models/message_content_request.dart';
import '../models/message_flags.dart';
import '../models/message_nonce_request.dart';
import '../models/message_reference_request.dart';
import '../models/message_response_schema.dart';
import '../models/object3.dart';
import '../models/poll_create_request.dart';
import '../models/rich_embed_request.dart';
import '../models/slack_webhook_request.dart';
import '../models/slack_webhook_response.dart';
import '../models/snowflake_type.dart';
import '../models/webhook_create_request.dart';
import '../models/webhook_create_response.dart';
import '../models/webhook_list_response.dart';
import '../models/webhook_message_edit_request.dart';
import '../models/webhook_response.dart';
import '../models/webhook_token_response.dart';
import '../models/webhook_token_update_request.dart';
import '../models/webhook_update_request.dart';

part 'webhooks_api.g.dart';

@RestApi()
abstract class WebhooksApi {
  factory WebhooksApi(Dio dio, {String? baseUrl}) = _WebhooksApi;

  /// List channel webhooks.
  ///
  /// Lists the webhooks in a channel. Requires the MANAGE_WEBHOOKS permission.
  ///
  /// [channelId] - The ID of the channel.
  @GET('/channels/{channel_id}/webhooks')
  Future<WebhookListResponse> listChannelWebhooks({
    @Path('channel_id') required SnowflakeType channelId,
  });

  /// Create webhook.
  ///
  /// Creates a webhook in a channel. Requires the MANAGE_WEBHOOKS permission.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/channels/{channel_id}/webhooks')
  Future<WebhookCreateResponse> createWebhook({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() required WebhookCreateRequest body,
  });

  /// List guild webhooks.
  ///
  /// Lists the webhooks in a guild. Requires the MANAGE_WEBHOOKS permission.
  ///
  /// [guildId] - The ID of the guild.
  @GET('/guilds/{guild_id}/webhooks')
  Future<WebhookListResponse> listGuildWebhooks({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Get webhook.
  ///
  /// Returns a webhook by its ID.
  ///
  /// [webhookId] - The ID of the webhook.
  @GET('/webhooks/{webhook_id}')
  Future<WebhookResponse> getWebhook({
    @Path('webhook_id') required SnowflakeType webhookId,
  });

  /// Update webhook.
  ///
  /// Updates a webhook's name, avatar or channel.
  ///
  /// [webhookId] - The ID of the webhook.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/webhooks/{webhook_id}')
  Future<WebhookResponse> updateWebhook({
    @Path('webhook_id') required SnowflakeType webhookId,
    @Body() WebhookUpdateRequest? body,
  });

  /// Delete webhook.
  ///
  /// Deletes a webhook.
  ///
  /// [webhookId] - The ID of the webhook.
  @DELETE('/webhooks/{webhook_id}')
  Future<void> deleteWebhook({
    @Path('webhook_id') required SnowflakeType webhookId,
  });

  /// Get webhook with token.
  ///
  /// Returns a webhook using its token instead of user authentication.
  ///
  /// [webhookId] - The ID of the webhook.
  ///
  /// [token] - The webhook token.
  @GET('/webhooks/{webhook_id}/{token}')
  Future<WebhookTokenResponse> getWebhookWithToken({
    @Path('webhook_id') required SnowflakeType webhookId,
    @Path('token') required String token,
  });

  /// Update webhook with token.
  ///
  /// Updates a webhook's name or avatar using its token.
  ///
  /// [webhookId] - The ID of the webhook.
  ///
  /// [token] - The webhook token.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/webhooks/{webhook_id}/{token}')
  Future<WebhookTokenResponse> updateWebhookWithToken({
    @Path('webhook_id') required SnowflakeType webhookId,
    @Path('token') required String token,
    @Body() WebhookTokenUpdateRequest? body,
  });

  /// Delete webhook with token.
  ///
  /// Deletes a webhook using its token.
  ///
  /// [webhookId] - The ID of the webhook.
  ///
  /// [token] - The webhook token.
  @DELETE('/webhooks/{webhook_id}/{token}')
  Future<void> deleteWebhookWithToken({
    @Path('webhook_id') required SnowflakeType webhookId,
    @Path('token') required String token,
  });

  /// Execute webhook.
  ///
  /// Posts a message to the webhook's channel.
  ///
  /// [webhookId] - The ID of the webhook.
  ///
  /// [token] - The webhook token.
  ///
  /// [wait] - Whether to wait for the webhook response.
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
  ///
  /// [username] - Name not received - field will be skipped.
  /// Name not received - field will be skipped.
  ///
  /// [avatarUrl] - Name not received - field will be skipped.
  /// Name not received - field will be skipped.
  ///
  /// [attachments] - Array of multipart attachment metadata objects.
  /// Name not received - field will be skipped.
  ///
  /// [threadName] - Name of the post to create when the webhook belongs to a forum or media channel (1-100 characters).
  /// Name not received - field will be skipped.
  ///
  /// [appliedTags] - IDs of the tags to apply to the new post (max 5).
  /// Name not received - field will be skipped.
  @MultiPart()
  @POST('/webhooks/{webhook_id}/{token}')
  Future<MessageResponseSchema> executeWebhook({
    @Path('webhook_id') required SnowflakeType webhookId,
    @Path('token') required String token,
    @Query('thread_id') String? threadId,
    @Part(name: 'content') MessageContentRequest? content,
    @Part(name: 'embeds') List<RichEmbedRequest>? embeds,
    @Part(name: 'poll') PollCreateRequest? poll,
    @Part(name: 'message_reference') MessageReferenceRequest? messageReference,
    @Part(name: 'allowed_mentions') AllowedMentionsRequest? allowedMentions,
    @Part(name: 'nonce') MessageNonceRequest? nonce,
    @Part(name: 'favorite_meme_id') SnowflakeType? favoriteMemeId,
    @Part(name: 'favorite_item_id') SnowflakeType? favoriteItemId,
    @Part(name: 'sticker_ids') List<SnowflakeType>? stickerIds,
    @Part(name: 'tts') bool? tts,
    @Part(name: 'username') String? username,
    @Part(name: 'avatar_url') String? avatarUrl,
    @Part(name: 'attachments') List<Object3>? attachments,
    @Part(name: 'thread_name') String? threadName,
    @Part(name: 'applied_tags') List<SnowflakeType>? appliedTags,
    @Query('wait') String? wait = 'false',
    @Part(name: 'flags') MessageFlags? flags = 0,
  });

  /// Execute GitHub webhook.
  ///
  /// Posts GitHub webhook events as messages in the webhook's channel.
  ///
  /// [webhookId] - The ID of the webhook.
  ///
  /// [token] - The webhook token.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/webhooks/{webhook_id}/{token}/github')
  Future<void> executeGithubWebhook({
    @Path('webhook_id') required SnowflakeType webhookId,
    @Path('token') required String token,
    @Body() required GitHubWebhook body,
    @Query('thread_id') String? threadId,
  });

  /// Execute Instatus webhook.
  ///
  /// Posts Instatus webhook events as messages in the webhook's channel.
  ///
  /// [webhookId] - The ID of the webhook.
  ///
  /// [token] - The webhook token.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/webhooks/{webhook_id}/{token}/instatus')
  Future<void> executeInstatusWebhook({
    @Path('webhook_id') required SnowflakeType webhookId,
    @Path('token') required String token,
    @Body() InstatusWebhook? body,
  });

  /// Execute Libredesk webhook.
  ///
  /// Posts Libredesk webhook events as messages in the webhook's channel.
  ///
  /// [webhookId] - The ID of the webhook.
  ///
  /// [token] - The webhook token.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/webhooks/{webhook_id}/{token}/libredesk')
  Future<void> executeLibredeskWebhook({
    @Path('webhook_id') required SnowflakeType webhookId,
    @Path('token') required String token,
    @Body() required LibredeskWebhook body,
    @Query('thread_id') String? threadId,
  });

  /// Get webhook message.
  ///
  /// Returns a message sent by the webhook.
  ///
  /// [webhookId] - The ID of the webhook.
  ///
  /// [token] - The webhook token.
  ///
  /// [messageId] - The ID of the message.
  @GET('/webhooks/{webhook_id}/{token}/messages/{message_id}')
  Future<MessageResponseSchema> getWebhookMessage({
    @Path('webhook_id') required SnowflakeType webhookId,
    @Path('token') required String token,
    @Path('message_id') required SnowflakeType messageId,
    @Query('thread_id') String? threadId,
  });

  /// Edit webhook message.
  ///
  /// Edits a message sent by the webhook.
  ///
  /// [webhookId] - The ID of the webhook.
  ///
  /// [token] - The webhook token.
  ///
  /// [messageId] - The ID of the message.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/webhooks/{webhook_id}/{token}/messages/{message_id}')
  Future<MessageResponseSchema> editWebhookMessage({
    @Path('webhook_id') required SnowflakeType webhookId,
    @Path('token') required String token,
    @Path('message_id') required SnowflakeType messageId,
    @Query('thread_id') String? threadId,
    @Body() WebhookMessageEditRequest? body,
  });

  /// Delete webhook message.
  ///
  /// Deletes a message sent by the webhook.
  ///
  /// [webhookId] - The ID of the webhook.
  ///
  /// [token] - The webhook token.
  ///
  /// [messageId] - The ID of the message.
  @DELETE('/webhooks/{webhook_id}/{token}/messages/{message_id}')
  Future<void> deleteWebhookMessage({
    @Path('webhook_id') required SnowflakeType webhookId,
    @Path('token') required String token,
    @Path('message_id') required SnowflakeType messageId,
    @Query('thread_id') String? threadId,
  });

  /// Execute Slack webhook.
  ///
  /// Posts Slack-formatted payloads as messages in the webhook's channel.
  ///
  /// [webhookId] - The ID of the webhook.
  ///
  /// [token] - The webhook token.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/webhooks/{webhook_id}/{token}/slack')
  Future<SlackWebhookResponse> executeSlackWebhook({
    @Path('webhook_id') required SnowflakeType webhookId,
    @Path('token') required String token,
    @Query('thread_id') String? threadId,
    @Body() SlackWebhookRequest? body,
  });
}
