import 'package:fluxer_dart/models/channel_response.dart';
import 'package:fluxer_dart/models/channel_type.dart';
import 'package:fluxer_dart/models/favorite_item_response.dart';
import 'package:fluxer_dart/models/favorites_state_response.dart';
import 'package:fluxer_dart/models/guild_audit_log_entry_response.dart';
import 'package:fluxer_dart/models/guild_emoji_response.dart';
import 'package:fluxer_dart/models/guild_member_response.dart';
import 'package:fluxer_dart/models/guild_role_response.dart';
import 'package:fluxer_dart/models/guild_sticker_response.dart';
import 'package:fluxer_dart/models/message_response_schema.dart';
import 'package:fluxer_dart/models/operator_pass_passes_response.dart';
import 'package:fluxer_dart/models/relationship_response.dart';
import 'package:fluxer_dart/models/saved_message_item_response.dart';
import 'package:fluxer_dart/models/thread_member_response.dart';
import 'package:fluxer_dart/models/user_partial_response.dart';
import 'package:fluxer_dart/models/user_private_response.dart';
import 'package:fluxer_dart/models/user_guild_settings_response.dart';
import 'package:fluxer_dart/models/user_settings_response.dart';
import 'package:fluxer_dart/models/web_authn_credential_response.dart';

import 'package:fluxer_dart/gateway_client/custom_status_storage.dart';
import 'package:fluxer_dart/gateway_client/gateway_event.dart';
import 'package:fluxer_dart/gateway_client/gateway_types.dart';

class EventParser {
  const EventParser();

  GatewayEvent parse(String eventType, Map<String, dynamic> data) {
    try {
      return switch (eventType) {
        'READY' => _parseReady(data),
        'RESUMED' => const ResumedEvent(),
        'MESSAGE_CREATE' => MessageCreateEvent(
          message: MessageResponseSchema.fromJson(data),
          guildId: data['guild_id'] as String?,
          channelType: (data['channel_type'] as num?)?.toInt(),
          member: _parseEmbeddedMember(data['member'], user: data['author']),
          mentionMembers: _parseMentionMembers(data['mentions']),
        ),
        'MESSAGE_UPDATE' => MessageUpdateEvent(
          message: MessageResponseSchema.fromJson(data),
          guildId: data['guild_id'] as String?,
          member: _parseEmbeddedMember(data['member'], user: data['author']),
          mentionMembers: _parseMentionMembers(data['mentions']),
        ),
        'MESSAGE_DELETE' => MessageDeleteEvent(
          channelId: data['channel_id'] as String,
          messageId: data['id'] as String,
          guildId: data['guild_id'] as String?,
        ),
        'MESSAGE_REACTION_ADD' => MessageReactionAddEvent(
          channelId: data['channel_id'] as String,
          messageId: data['message_id'] as String,
          userId: data['user_id'] as String,
          emoji: ReactionEmoji.fromJson(data['emoji'] as Map<String, dynamic>),
          guildId: data['guild_id'] as String?,
          member: _parseEmbeddedMember(data['member']),
        ),
        'MESSAGE_REACTION_REMOVE' => MessageReactionRemoveEvent(
          channelId: data['channel_id'] as String,
          messageId: data['message_id'] as String,
          userId: data['user_id'] as String,
          emoji: ReactionEmoji.fromJson(data['emoji'] as Map<String, dynamic>),
          guildId: data['guild_id'] as String?,
          member: _parseEmbeddedMember(data['member']),
        ),
        'MESSAGE_REACTION_REMOVE_ALL' => MessageReactionRemoveAllEvent(
          channelId: data['channel_id'] as String,
          messageId: data['message_id'] as String,
          guildId: data['guild_id'] as String?,
        ),
        'MESSAGE_REACTION_REMOVE_EMOJI' => MessageReactionRemoveEmojiEvent(
          channelId: data['channel_id'] as String,
          messageId: data['message_id'] as String,
          emoji: ReactionEmoji.fromJson(data['emoji'] as Map<String, dynamic>),
          guildId: data['guild_id'] as String?,
        ),
        'CHANNEL_CREATE' => ChannelCreateEvent(
          channel: ChannelResponse.fromJson(data),
        ),
        'CHANNEL_UPDATE' => ChannelUpdateEvent(
          channel: ChannelResponse.fromJson(data),
        ),
        'CHANNEL_DELETE' => ChannelDeleteEvent(
          channelId: data['id'] as String,
          guildId: data['guild_id'] as String?,
        ),
        'GUILD_CREATE' => GuildCreateEvent(
          guild: GuildCreateData.fromJson(data),
        ),
        'GUILD_UPDATE' => GuildUpdateEvent(
          guild: GuildCreateData.fromJson(data),
        ),
        'GUILD_DELETE' => GuildDeleteEvent(
          guildId: data['id'] as String,
          unavailable: data['unavailable'] as bool? ?? false,
          unavailableHidden: data['unavailable_hidden'] as bool? ?? false,
        ),
        'GUILD_MEMBER_ADD' => GuildMemberAddEvent(
          guildId: data['guild_id'] as String,
          member: GuildMemberResponse.fromJson(data),
        ),
        'GUILD_MEMBER_UPDATE' => GuildMemberUpdateEvent(
          guildId: data['guild_id'] as String,
          member: GuildMemberResponse.fromJson(data),
        ),
        'GUILD_MEMBER_REMOVE' => GuildMemberRemoveEvent(
          guildId: data['guild_id'] as String,
          userId:
              data['user_id'] as String? ??
              (data['user'] as Map<String, dynamic>)['id'] as String,
        ),
        'PRESENCE_UPDATE' => _parsePresenceUpdate(data),
        'TYPING_START' => TypingStartEvent(
          channelId: data['channel_id'] as String,
          userId: data['user_id'] as String,
          timestamp: DateTime.fromMillisecondsSinceEpoch(
            (data['timestamp'] as num).toInt() * 1000,
          ),
          guildId: data['guild_id'] as String?,
          member: data['member'] == null
              ? null
              : GuildMemberResponse.fromJson(
                  data['member'] as Map<String, dynamic>,
                ),
        ),
        'RELATIONSHIP_ADD' => RelationshipAddEvent(
          relationship: _parseRelationship(data),
        ),
        'RELATIONSHIP_UPDATE' => RelationshipUpdateEvent(
          relationship: _parseRelationship(data),
        ),
        'RELATIONSHIP_REMOVE' => RelationshipRemoveEvent(
          userId: data['id'] as String,
        ),

        'USER_UPDATE' => UserUpdateEvent(
          user: UserPrivateResponse.fromJson(data),
        ),
        'USER_SETTINGS_UPDATE' => UserSettingsUpdateEvent(
          settings: UserSettingsResponse.fromJson(data),
          data: data,
        ),
        'USER_GUILD_SETTINGS_UPDATE' => UserGuildSettingsUpdateEvent(
          guildId: data['guild_id'] as String?,
          data: data,
        ),
        'USER_NOTE_UPDATE' => UserNoteUpdateEvent(
          userId: data['id'] as String,
          note: data['note'] as String?,
        ),
        'USER_CONNECTIONS_UPDATE' => UserConnectionsUpdateEvent(data: data),
        'AUTH_SESSION_CHANGE' => AuthSessionChangeEvent(
          newToken: data['new_token'] as String?,
          newAuthSessionIdHash: data['new_auth_session_id_hash'] as String?,
        ),

        'MESSAGE_DELETE_BULK' => MessageDeleteBulkEvent(
          channelId: data['channel_id'] as String,
          ids: (data['ids'] as List<dynamic>).cast<String>(),
          guildId: data['guild_id'] as String?,
        ),
        'MESSAGE_ACK' => MessageAckEvent(
          channelId: data['channel_id'] as String,
          messageId: data['message_id'] as String,
          mentionCount: data['mention_count'] as int?,
          manual: data['manual'] as bool?,
          version: data['version'] as String?,
          flags: (data['flags'] as num?)?.toInt(),
        ),
        'MESSAGE_REACTION_ADD_MANY' => MessageReactionAddManyEvent(
          channelId: data['channel_id'] as String,
          messageId: data['message_id'] as String,
          reactions: (data['reactions'] as List<dynamic>)
              .cast<Map<String, dynamic>>(),
          guildId: data['guild_id'] as String?,
        ),
        'MESSAGE_POLL_VOTE_ADD' => MessagePollVoteAddEvent(
          channelId: data['channel_id'] as String,
          messageId: data['message_id'] as String,
          vote: GatewayPollVote.fromJson(data),
          guildId: data['guild_id'] as String?,
        ),
        'MESSAGE_POLL_VOTE_REMOVE' => MessagePollVoteRemoveEvent(
          channelId: data['channel_id'] as String,
          messageId: data['message_id'] as String,
          vote: GatewayPollVote.fromJson(data),
          guildId: data['guild_id'] as String?,
        ),
        'MESSAGE_POLL_VOTE_ADD_MANY' => MessagePollVoteAddManyEvent(
          channelId: data['channel_id'] as String,
          messageId: data['message_id'] as String,
          votes: (data['votes'] as List<dynamic>)
              .map((e) => GatewayPollVote.fromJson(e as Map<String, dynamic>))
              .toList(),
          guildId: data['guild_id'] as String?,
        ),
        'MESSAGE_POLL_VOTE_REMOVE_MANY' => MessagePollVoteRemoveManyEvent(
          channelId: data['channel_id'] as String,
          messageId: data['message_id'] as String,
          votes: (data['votes'] as List<dynamic>)
              .map((e) => GatewayPollVote.fromJson(e as Map<String, dynamic>))
              .toList(),
          guildId: data['guild_id'] as String?,
        ),
        'MESSAGE_POLL_OWN_VOTES_UPDATE' => MessagePollOwnVotesUpdateEvent(
          channelId: data['channel_id'] as String,
          messageId: data['message_id'] as String,
          answerIds: (data['answer_ids'] as List<dynamic>)
              .map((e) => (e as num).toInt())
              .toList(),
          guildId: data['guild_id'] as String?,
        ),

        'CHANNEL_UPDATE_BULK' => ChannelUpdateBulkEvent(
          channels: (data['channels'] as List<dynamic>)
              .map((e) => ChannelResponse.fromJson(e as Map<String, Object?>))
              .toList(),
        ),
        'CHANNEL_PINS_UPDATE' => ChannelPinsUpdateEvent(
          channelId: data['channel_id'] as String,
          guildId: data['guild_id'] as String?,
          lastPinTimestamp: data['last_pin_timestamp'] as String?,
        ),
        'CHANNEL_PINS_ACK' => ChannelPinsAckEvent(
          channelId: data['channel_id'] as String,
          timestamp: data['timestamp'] as String?,
        ),
        'CHANNEL_RECIPIENT_ADD' => ChannelRecipientAddEvent(
          channelId: data['channel_id'] as String,
          user: UserPartialResponse.fromJson(
            data['user'] as Map<String, Object?>,
          ),
        ),
        'CHANNEL_RECIPIENT_REMOVE' => ChannelRecipientRemoveEvent(
          channelId: data['channel_id'] as String,
          user: UserPartialResponse.fromJson(
            data['user'] as Map<String, Object?>,
          ),
        ),
        'PASSIVE_UPDATES' => _parsePassiveUpdates(data),

        'THREAD_CREATE' => ThreadCreateEvent(
          channel: ChannelResponse.fromJson(data),
          newlyCreated: data['newly_created'] as bool? ?? false,
        ),
        'THREAD_UPDATE' => ThreadUpdateEvent(
          channel: ChannelResponse.fromJson(data),
        ),
        'THREAD_DELETE' => ThreadDeleteEvent(
          id: data['id'] as String,
          guildId: data['guild_id'] as String,
          parentId: data['parent_id'] as String,
          type: ChannelType.fromJson((data['type'] as num).toInt()),
        ),
        'THREAD_LIST_SYNC' => ThreadListSyncEvent(
          guildId: data['guild_id'] as String,
          channelIds: (data['channel_ids'] as List<dynamic>?)?.cast<String>(),
          threads: _parseListSafe(
            data['threads'],
            (e) => ChannelResponse.fromJson(e as Map<String, Object?>),
          ),
          members: _parseListSafe(
            data['members'],
            (e) => ThreadMemberResponse.fromJson(e as Map<String, Object?>),
          ),
        ),
        'THREAD_MEMBER_UPDATE' => ThreadMemberUpdateEvent(
          guildId: data['guild_id'] as String,
          member: ThreadMemberResponse.fromJson(data),
        ),
        'THREAD_MEMBERS_UPDATE' => ThreadMembersUpdateEvent(
          id: data['id'] as String,
          guildId: data['guild_id'] as String,
          memberCount: (data['member_count'] as num).toInt(),
          addedMembers: data['added_members'] is List
              ? _parseListSafe(
                  data['added_members'],
                  (e) => ThreadMemberEntry.fromJson(e as Map<String, dynamic>),
                )
              : null,
          removedMemberIds: (data['removed_member_ids'] as List<dynamic>?)
              ?.cast<String>(),
        ),
        'THREAD_MEMBER_LIST_UPDATE' => ThreadMemberListUpdateEvent(
          guildId: data['guild_id'] as String,
          threadId: data['thread_id'] as String,
          members: _parseListSafe(
            data['members'],
            (e) => ThreadMemberEntry.fromJson(e as Map<String, dynamic>),
          ),
        ),
        'FORUM_UNREADS' => ForumUnreadsEvent(
          guildId: data['guild_id'] as String,
          channelId: data['channel_id'] as String,
          threads: _parseListSafe(
            data['threads'],
            (e) => ForumUnreadEntry.fromJson(e as Map<String, dynamic>),
          ),
        ),

        'GUILD_ROLE_CREATE' => GuildRoleCreateEvent(
          guildId: data['guild_id'] as String,
          role: GuildRoleResponse.fromJson(
            data['role'] as Map<String, Object?>,
          ),
        ),
        'GUILD_ROLE_UPDATE' => GuildRoleUpdateEvent(
          guildId: data['guild_id'] as String,
          role: GuildRoleResponse.fromJson(
            data['role'] as Map<String, Object?>,
          ),
        ),
        'GUILD_ROLE_DELETE' => GuildRoleDeleteEvent(
          guildId: data['guild_id'] as String,
          roleId: data['role_id'] as String,
        ),
        'GUILD_ROLE_UPDATE_BULK' => GuildRoleUpdateBulkEvent(
          guildId: data['guild_id'] as String,
          roles: (data['roles'] as List<dynamic>)
              .map((e) => GuildRoleResponse.fromJson(e as Map<String, Object?>))
              .toList(),
        ),

        'GUILD_BAN_ADD' => GuildBanAddEvent(
          guildId: data['guild_id'] as String,
          userId: (data['user'] as Map)['id'] as String,
        ),
        'GUILD_AUDIT_LOG_ENTRY_CREATE' => GuildAuditLogEntryCreateEvent(
          guildId: data['guild_id'] as String,
          entry: GuildAuditLogEntryResponse.fromJson(
            data.cast<String, Object?>(),
          ),
        ),
        'RATE_LIMITED' => RateLimitedEvent(
          opcode: (data['opcode'] as num).toInt(),
          retryAfter: Duration(
            microseconds: ((data['retry_after'] as num) * 1000000).round(),
          ),
          meta:
              (data['meta'] as Map?)?.cast<String, Object?>() ??
              const <String, Object?>{},
        ),
        'GUILD_BAN_REMOVE' => GuildBanRemoveEvent(
          guildId: data['guild_id'] as String,
          userId: (data['user'] as Map)['id'] as String,
        ),

        'GUILD_EMOJIS_UPDATE' => GuildEmojisUpdateEvent(
          guildId: data['guild_id'] as String,
          emojis: (data['emojis'] as List<dynamic>)
              .map(
                (e) => GuildEmojiResponse.fromJson(e as Map<String, Object?>),
              )
              .toList(),
        ),
        'GUILD_STICKERS_UPDATE' => GuildStickersUpdateEvent(
          guildId: data['guild_id'] as String,
          stickers: (data['stickers'] as List<dynamic>)
              .map(
                (e) => GuildStickerResponse.fromJson(e as Map<String, Object?>),
              )
              .toList(),
        ),

        'GUILD_SYNC' => GuildSyncEvent(guild: GuildCreateData.fromJson(data)),
        'OPERATOR_PASS_UPDATE' => OperatorPassUpdateEvent(
          passes: OperatorPassPassesResponse.fromJson(data),
        ),
        'GUILD_MEMBERS_CHUNK' => GuildMembersChunkEvent(
          guildId: data['guild_id'] as String,
          members: (data['members'] as List<dynamic>)
              .map(
                (e) => GuildMemberResponse.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
          chunkIndex: data['chunk_index'] as int,
          chunkCount: data['chunk_count'] as int,
          presences: (data['presences'] as List<dynamic>?)
              ?.cast<Map<String, dynamic>>(),
          nonce: data['nonce'] as String?,
        ),
        'GUILD_MEMBER_LIST_UPDATE' => _parseMemberListUpdate(data),

        'PRESENCE_UPDATE_BULK' => PresenceUpdateBulkEvent(
          presences: (data['presences'] as List<dynamic>)
              .cast<Map<String, dynamic>>(),
          guildId: data['guild_id'] as String?,
        ),

        'VOICE_STATE_UPDATE' => VoiceStateUpdateEvent(
          state: VoiceState.fromJson(data),
          member: _parseEmbeddedMember(data['member']),
        ),
        'VOICE_SERVER_UPDATE' when data['p2p'] == true =>
          VoiceServerP2pUpdateEvent(
            connectionId: data['connection_id'] as String,
            iceServers: (data['ice_servers'] as List<dynamic>)
                .cast<Map<String, dynamic>>()
                .map(
                  (server) => VoiceIceServer(
                    urls: (server['urls'] as List<dynamic>).cast<String>(),
                  ),
                )
                .toList(),
            guildId: data['guild_id'] as String?,
            channelId: data['channel_id'] as String?,
          ),
        'VOICE_SERVER_UPDATE' when data['fluxer_voice'] == true =>
          VoiceServerFluxerUpdateEvent(
            token: data['token'] as String? ?? '',
            endpoint: data['endpoint'] as String?,
            connectionId: data['connection_id'] as String,
            regionId: data['region_id'] as String?,
            guildId: data['guild_id'] as String?,
            channelId: data['channel_id'] as String?,
          ),
        'STREAM_CREATE' => StreamCreateEvent(
          streamKey: data['stream_key'] as String,
          rtcServerId: data['rtc_server_id'] as String,
          rtcChannelId: data['rtc_channel_id'] as String,
          viewerIds: _snowflakeIds(data['viewer_ids']),
          paused: data['paused'] == true,
        ),
        'STREAM_SERVER_UPDATE' => StreamServerUpdateEvent(
          streamKey: data['stream_key'] as String,
          token: data['token'] as String? ?? '',
          endpoint: data['endpoint'] as String?,
          guildId: data['guild_id'] as String?,
        ),
        'STREAM_DELETE' => StreamDeleteEvent(
          streamKey: data['stream_key'] as String,
          reason: data['reason'] as String? ?? '',
          unavailable: data['unavailable'] == true,
        ),
        'VOICE_SERVER_UPDATE' => VoiceServerUpdateEvent(
          token: data['token'] as String,
          endpoint: data['endpoint'] as String,
          connectionId: data['connection_id'] as String,
          guildId: data['guild_id'] as String?,
          channelId: data['channel_id'] as String?,
          e2eeKey: data['e2ee_key'] as String?,
          room: data['room'] as String?,
        ),
        'VOICE_JOIN_QUEUED' => VoiceJoinQueuedEvent(
          guildId: data['guild_id'] as String?,
          channelId: data['channel_id'] as String,
          retryAfterMs: (data['retry_after_ms'] as num?)?.toInt() ?? 0,
        ),
        'STAGE_INSTANCE_CREATE' => StageInstanceCreateEvent(
          instance: GatewayStageInstance.fromJson(data),
        ),
        'STAGE_INSTANCE_UPDATE' => StageInstanceUpdateEvent(
          instance: GatewayStageInstance.fromJson(data),
        ),
        'STAGE_INSTANCE_DELETE' => StageInstanceDeleteEvent(
          instance: GatewayStageInstance.fromJson(data),
        ),
        'STAGE_COUNTS_UPDATE' => StageCountsUpdateEvent(
          guildId: data['guild_id'] as String,
          counts: GatewayStageCounts.fromJson(data),
        ),
        'STAGE_AUDIENCE_LIST_UPDATE' => _parseStageAudienceListUpdate(data),
        'STAGE_VOICE_STATES_SYNC' => StageVoiceStatesSyncEvent(
          guildId: data['guild_id'] as String,
          channelId: data['channel_id'] as String,
          voiceStates: (data['voice_states'] as List<dynamic>? ?? const [])
              .map((e) => VoiceState.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        'VOICE_SIGNAL' => VoiceSignalEvent(
          channelId: data['channel_id'] as String,
          from: data['from'] as String,
          userId: data['user_id'] as String,
          data: data['data'] as Map<String, dynamic>,
          guildId: data['guild_id'] as String?,
        ),

        'CALL_CREATE' => _parseCallCreate(data),
        'CALL_UPDATE' => _parseCallUpdate(data),
        'CALL_DELETE' => CallDeleteEvent(
          channelId: data['channel_id'] as String,
          unavailable: data['unavailable'] as bool? ?? false,
        ),
        'ENTRANCE_SOUND_PLAY' => EntranceSoundPlayEvent(
          userId: data['user_id'] as String,
          channelId: data['channel_id'] as String,
          soundId: data['sound_id'] as String,
          hash: data['hash'] as String,
          url: data['url'] as String,
          durationMs: (data['duration_ms'] as num).toInt(),
          contentType: data['content_type'] as String,
          guildId: data['guild_id'] as String?,
        ),
        'GUILD_SOUNDBOARD_SOUND_CREATE' ||
        'GUILD_SOUNDBOARD_SOUND_UPDATE' => GuildSoundboardSoundUpsertEvent(
          guildId: data['guild_id'] as String,
          sounds: GuildCreateData.parseSoundboardSounds([data]),
        ),
        'GUILD_SOUNDBOARD_SOUNDS_UPDATE' => GuildSoundboardSoundUpsertEvent(
          guildId: data['guild_id'] as String,
          sounds: GuildCreateData.parseSoundboardSounds(
            data['soundboard_sounds'],
          ),
          enablesSoundboard: true,
        ),
        'GUILD_SOUNDBOARD_SOUND_DELETE' => GuildSoundboardSoundDeleteEvent(
          guildId: data['guild_id'] as String,
          soundId: data['sound_id'] as String,
        ),
        'SOUNDBOARD_SOUNDS' => SoundboardSoundsEvent(
          guildId: data['guild_id'] as String,
          sounds: GuildCreateData.parseSoundboardSounds(
            data['soundboard_sounds'],
          ),
        ),
        'VOICE_CHANNEL_EFFECT_SEND' => VoiceChannelEffectSendEvent(
          channelId: data['channel_id'] as String,
          userId: data['user_id'] as String,
          guildId: data['guild_id'] as String?,
          soundId: data['sound_id']?.toString(),
          soundVolume: (data['sound_volume'] as num?)?.toDouble() ?? 1,
          emoji: switch (data['emoji']) {
            final Map<String, dynamic> emoji =>
              VoiceChannelEffectEmoji.fromJson(emoji),
            _ => null,
          },
          animationType: (data['animation_type'] as num?)?.toInt(),
        ),
        'GUILD_HEALTH_UPDATE' => GuildHealthUpdateEvent(
          guildId: data['guild_id'] as String,
          degraded: data['degraded'] as bool? ?? false,
        ),
        'GUILD_COUNTS_UPDATE' => GuildCountsUpdateEvent(
          counts: _parseGuildCountEntries(data['counts']),
        ),
        'CHANNEL_MEMBER_COUNTS_UPDATE' => ChannelMemberCountsUpdateEvent(
          counts: _parseChannelMemberCountEntries(data['counts']),
        ),

        'INVITE_CREATE' => InviteCreateEvent(data: data),
        'INVITE_DELETE' => InviteDeleteEvent(
          code: data['code'] as String,
          guildId: data['guild_id'] as String?,
        ),

        'SAVED_MESSAGE_CREATE' => SavedMessageCreateEvent(
          message: MessageResponseSchema.fromJson(data),
        ),
        'SAVED_MESSAGE_DELETE' => SavedMessageDeleteEvent(
          messageId: data['message_id'] as String,
        ),
        'RECENT_MENTION_DELETE' => RecentMentionDeleteEvent(
          messageId: data['message_id'] as String,
        ),

        'WEBHOOKS_UPDATE' => WebhooksUpdateEvent(
          channelId: data['channel_id'] as String,
          guildId: data['guild_id'] as String,
        ),
        'FAVORITE_MEME_CREATE' => FavoriteMemeCreateEvent(data: data),
        'FAVORITE_MEME_UPDATE' => FavoriteMemeUpdateEvent(data: data),
        'FAVORITE_MEME_DELETE' => FavoriteMemeDeleteEvent(
          id: _snowflakeId(data['id'] ?? data['meme_id']) ?? '',
        ),
        'FAVORITE_ITEM_CREATE' => _parseFavoriteItemCreate(data),
        'FAVORITE_ITEM_UPDATE' => _parseFavoriteItemUpdate(data),
        'FAVORITE_ITEMS_UPDATE' => FavoriteItemsUpdateEvent(
          items: <FavoriteItemResponse>[
            for (final Object? item in data['items'] as List<dynamic>)
              if (!_isSavedMessageItem(item))
                FavoriteItemResponse.fromJson(
                  (item! as Map).cast<String, Object?>(),
                ),
          ],
          version: _snowflakeId(data['version']),
        ),
        'FAVORITE_ITEM_DELETE' => _parseFavoriteItemDelete(data),
        'FAVORITES_STATE_UPDATE' => FavoritesStateUpdateEvent(
          state: FavoritesStateResponse.fromJson(data),
          resync: data['resync'] == true,
        ),

        _ => UnknownGatewayEvent(eventType: eventType, data: data),
      };
    } catch (error) {
      return UnknownGatewayEvent(
        eventType: eventType,
        data: data,
        parseError: error,
      );
    }
  }

  GatewayEvent? parseList(String eventType, List<dynamic> data) {
    try {
      return switch (eventType) {
        'WEBAUTHN_CREDENTIALS_UPDATE' => WebauthnCredentialsUpdateEvent(
          credentials: data
              .map(
                (e) => WebAuthnCredentialResponse.fromJson(
                  (e as Map).cast<String, Object?>(),
                ),
              )
              .toList(),
        ),
        'USER_PINNED_DMS_UPDATE' => UserPinnedDmsUpdateEvent(
          pinnedDmChannelIds: data.map((dynamic id) => id.toString()).toList(),
        ),
        'SESSIONS_REPLACE' => const SessionsReplaceEvent(),
        _ => null,
      };
    } catch (_) {
      return null;
    }
  }

  GuildMemberResponse? _parseEmbeddedMember(Object? member, {Object? user}) {
    if (member is! Map<String, dynamic>) {
      return null;
    }
    try {
      return GuildMemberResponse.fromJson(<String, Object?>{
        ...member,
        'user': ?user,
      });
    } catch (_) {
      return null;
    }
  }

  List<GuildMemberResponse> _parseMentionMembers(Object? mentions) {
    if (mentions is! List) {
      return const <GuildMemberResponse>[];
    }
    final List<GuildMemberResponse> members = <GuildMemberResponse>[];
    for (final Object? mention in mentions) {
      if (mention is! Map<String, dynamic>) {
        continue;
      }
      final GuildMemberResponse? member = _parseEmbeddedMember(
        mention['member'],
        user: <String, Object?>{
          for (final MapEntry<String, dynamic> entry in mention.entries)
            if (entry.key != 'member') entry.key: entry.value,
        },
      );
      if (member != null) {
        members.add(member);
      }
    }
    return members;
  }

  static bool _isSavedMessageItem(Object? item) =>
      item is Map && item['kind'] == 'message';

  static List<String> _snowflakeIds(Object? value) => <String>[
    if (value is List)
      for (final Object? id in value)
        if (_snowflakeId(id) case final String parsed) parsed,
  ];

  GatewayEvent _parseFavoriteItemCreate(Map<String, dynamic> data) {
    final Map<String, Object?> item = (data['item'] as Map)
        .cast<String, Object?>();
    if (_isSavedMessageItem(item)) {
      return SavedMessageItemCreateEvent(
        item: SavedMessageItemResponse.fromJson(item),
      );
    }
    return FavoriteItemCreateEvent(
      item: FavoriteItemResponse.fromJson(item),
      version: _snowflakeId(data['version']),
      nonce: data['nonce'] as String?,
    );
  }

  GatewayEvent _parseFavoriteItemUpdate(Map<String, dynamic> data) {
    final Map<String, Object?> item = (data['item'] as Map)
        .cast<String, Object?>();
    if (_isSavedMessageItem(item)) {
      return SavedMessageItemUpdateEvent(
        item: SavedMessageItemResponse.fromJson(item),
      );
    }
    return FavoriteItemUpdateEvent(
      item: FavoriteItemResponse.fromJson(item),
      version: _snowflakeId(data['version']),
    );
  }

  GatewayEvent _parseFavoriteItemDelete(Map<String, dynamic> data) {
    if (data['kind'] == 'message') {
      return SavedMessageItemDeleteEvent(
        itemIds: _snowflakeIds(data['item_ids']),
        messageIds: _snowflakeIds(data['message_ids']),
        resync: data['resync'] == true,
      );
    }
    return FavoriteItemDeleteEvent(
      itemIds: _snowflakeIds(data['item_ids']),
      version: _snowflakeId(data['version']),
    );
  }

  ReadyEvent _parseReady(Map<String, dynamic> data) {
    final _DropCounter drops = _DropCounter();
    final privateChannels = _parseListSafe(
      data['private_channels'],
      (e) => ChannelResponse.fromJson(e as Map<String, Object?>),
      drops: drops,
    );

    final Map<String, Object?> usersById = <String, Object?>{
      for (final Object? user in data['users'] as List<dynamic>? ?? const [])
        if (user is Map && user['id'] is String) user['id'] as String: user,
    };
    final Object? self = data['user'];
    if (self is Map && self['id'] is String) {
      usersById.putIfAbsent(self['id'] as String, () => self);
    }
    final List<GuildCreateData> guilds = <GuildCreateData>[];
    final List<ReadyUnavailableGuild> unavailableGuilds =
        <ReadyUnavailableGuild>[];
    for (final Object? rawGuild
        in data['guilds'] as List<dynamic>? ?? const []) {
      if (rawGuild is! Map<String, dynamic>) {
        drops.count++;
        continue;
      }
      final Object? id = rawGuild['id'];
      if (rawGuild['unavailable'] == true) {
        if (id is String) {
          unavailableGuilds.add(
            ReadyUnavailableGuild(
              id: id,
              hidden: rawGuild['unavailable_hidden'] == true,
            ),
          );
        } else {
          drops.count++;
        }
        continue;
      }
      try {
        guilds.add(
          GuildCreateData.fromJson(_withHydratedMembers(rawGuild, usersById)),
        );
      } catch (_) {
        drops.count++;
        if (id is String) {
          unavailableGuilds.add(ReadyUnavailableGuild(id: id));
        }
      }
    }
    final relationships = _parseListSafe(
      data['relationships'],
      (dynamic raw) => _parseRelationship(
        raw is Map && raw['user'] == null && usersById[raw['id']] != null
            ? <dynamic, dynamic>{...raw, 'user': usersById[raw['id']]}
            : raw,
      ),
      drops: drops,
    );

    final readStates = _parseListSafe(
      data['read_states'],
      (e) => GatewayReadState.fromJson(e as Map<String, dynamic>),
      drops: drops,
    );

    final presencesRaw = data['presences'] as List<dynamic>? ?? [];
    final presences = presencesRaw.cast<Map<String, dynamic>>().toList();

    final userSettingsRaw = data['user_settings'] as Map<String, dynamic>?;
    final userSettings = userSettingsRaw != null
        ? UserSettingsResponse.fromJson(userSettingsRaw)
        : null;

    final userGuildSettingsRaw = data['user_guild_settings'] as List<dynamic>?;
    final userGuildSettings = userGuildSettingsRaw != null
        ? userGuildSettingsRaw
              .cast<Map<String, dynamic>>()
              .map((e) => UserGuildSettingsResponse.fromJson(e))
              .toList()
        : null;

    final notesRaw = data['notes'] as Map<String, dynamic>?;
    final notes = notesRaw?.map((key, value) => MapEntry(key, value as String));

    final pinnedDmsRaw = data['pinned_dms'] as List<dynamic>?;
    final pinnedDms = pinnedDmsRaw?.cast<String>().toList();

    final favoriteMemes = (data['favorite_memes'] as List<dynamic>?)
        ?.cast<Map<String, dynamic>>()
        .toList();

    final users = (data['users'] as List<dynamic>?)
        ?.cast<Map<String, dynamic>>()
        .toList();

    final rtcRegions = (data['rtc_regions'] as List<dynamic>?)
        ?.cast<Map<String, dynamic>>()
        .toList();

    final List<WebAuthnCredentialResponse>? webauthnCredentials =
        data['webauthn_credentials'] == null
        ? null
        : _parseListSafe(
            data['webauthn_credentials'],
            (dynamic e) => WebAuthnCredentialResponse.fromJson(
              (e as Map).cast<String, Object?>(),
            ),
            drops: drops,
          );

    return ReadyEvent(
      sessionId: data['session_id'] as String,
      user: UserPrivateResponse.fromJson(data['user'] as Map<String, dynamic>),
      guilds: guilds,
      unavailableGuilds: unavailableGuilds,
      privateChannels: privateChannels,
      relationships: relationships,
      readStates: readStates,
      presences: presences,
      userSettings: userSettings,
      userGuildSettings: userGuildSettings,
      notes: notes,
      countryCode: data['country_code'] as String?,
      pinnedDms: pinnedDms,
      favoriteMemes: favoriteMemes,
      users: users,
      authSessionIdHash: data['auth_session_id_hash'] as String?,
      staticClientSessionId: data['static_client_session_id'] as String?,
      rtcRegions: rtcRegions,
      webauthnCredentials: webauthnCredentials,
      latitude: switch (data['latitude']) {
        final String value => value,
        _ => null,
      },
      longitude: switch (data['longitude']) {
        final String value => value,
        _ => null,
      },
      droppedItems: drops.count,
      stageChannels: data['stage_channels'] == true,
      favorites: switch (data['favorites']) {
        final Map<dynamic, dynamic> favorites =>
          FavoritesStateResponse.fromJson(favorites.cast<String, Object?>()),
        _ => null,
      },
    );
  }

  static Map<String, dynamic> _withHydratedMembers(
    Map<String, dynamic> rawGuild,
    Map<String, Object?> usersById,
  ) {
    final Object? members = rawGuild['members'];
    if (members is! List || usersById.isEmpty) {
      return rawGuild;
    }
    List<Object?>? hydrated;
    for (var i = 0; i < members.length; i++) {
      final Object? member = members[i];
      if (member is! Map<String, dynamic>) {
        continue;
      }
      final Object? user = member['user'];
      if (user is! Map || user.containsKey('username')) {
        continue;
      }
      final Object? fullUser = usersById[user['id']];
      if (fullUser == null) {
        continue;
      }
      hydrated ??= List<Object?>.of(members);
      hydrated[i] = <String, dynamic>{...member, 'user': fullUser};
    }
    if (hydrated == null) {
      return rawGuild;
    }
    return <String, dynamic>{...rawGuild, 'members': hydrated};
  }

  static RelationshipResponse _parseRelationship(dynamic raw) {
    final Map<String, Object?> json = Map<String, Object?>.from(
      raw as Map<dynamic, dynamic>,
    );
    json['share_voice_activity'] ??= true;
    json['friend_shares_voice_activity'] ??= true;
    return RelationshipResponse.fromJson(json);
  }

  static List<T> _parseListSafe<T>(
    dynamic rawList,
    T Function(dynamic) parser, {
    _DropCounter? drops,
  }) {
    if (rawList is! List) return [];
    final result = <T>[];
    for (final item in rawList) {
      try {
        result.add(parser(item));
      } catch (_) {
        drops?.count++;
      }
    }
    return result;
  }

  static List<GuildCountEntry> _parseGuildCountEntries(dynamic raw) {
    if (raw is! List) {
      return const <GuildCountEntry>[];
    }
    final List<GuildCountEntry> counts = <GuildCountEntry>[];
    for (final dynamic item in raw) {
      if (item is! Map) {
        continue;
      }
      final Map<String, dynamic> map = Map<String, dynamic>.from(item);
      final String? guildId = map['guild_id'] as String?;
      final int? memberCount = (map['member_count'] as num?)?.toInt();
      final int? onlineCount = (map['online_count'] as num?)?.toInt();
      if (guildId == null || memberCount == null || onlineCount == null) {
        continue;
      }
      counts.add(
        GuildCountEntry(
          guildId: guildId,
          memberCount: memberCount,
          onlineCount: onlineCount,
        ),
      );
    }
    return counts;
  }

  static List<ChannelMemberCountEntry> _parseChannelMemberCountEntries(
    dynamic raw,
  ) {
    if (raw is! List) {
      return const <ChannelMemberCountEntry>[];
    }
    final List<ChannelMemberCountEntry> counts = <ChannelMemberCountEntry>[];
    for (final dynamic item in raw) {
      if (item is! Map) {
        continue;
      }
      final Map<String, dynamic> map = Map<String, dynamic>.from(item);
      final String? guildId = map['guild_id'] as String?;
      final String? channelId = map['channel_id'] as String?;
      final int? memberCount = (map['member_count'] as num?)?.toInt();
      final int? onlineCount = (map['online_count'] as num?)?.toInt();
      if (guildId == null ||
          channelId == null ||
          memberCount == null ||
          onlineCount == null) {
        continue;
      }
      counts.add(
        ChannelMemberCountEntry(
          guildId: guildId,
          channelId: channelId,
          memberCount: memberCount,
          onlineCount: onlineCount,
        ),
      );
    }
    return counts;
  }

  PresenceUpdateEvent _parsePresenceUpdate(Map<String, dynamic> data) {
    final user = data['user'] as Map<String, dynamic>?;
    final userId = user?['id'] as String? ?? data['user_id'] as String;
    final customStatusMap = data['custom_status'] as Map<String, dynamic>?;

    return PresenceUpdateEvent(
      userId: userId,
      status: data['status'] as String,
      customStatus: serializeCustomStatusMap(customStatusMap),
      mobile: data['mobile'] as bool? ?? false,
      user: _parsePresenceUser(user),
    );
  }

  static UserPartialResponse? _parsePresenceUser(Map<String, dynamic>? user) {
    if (user == null || user['username'] == null) {
      return null;
    }
    try {
      return UserPartialResponse.fromJson(user);
    } catch (_) {
      return null;
    }
  }

  GuildMemberListUpdateEvent _parseMemberListUpdate(Map<String, dynamic> data) {
    return GuildMemberListUpdateEvent(
      guildId: data['guild_id'] as String,
      id: data['id'] as String,
      channelId: data['channel_id'] as String?,
      memberCount: data['member_count'] as int,
      onlineCount: data['online_count'] as int,
      groups: (data['groups'] as List<dynamic>)
          .map((e) => MemberListGroup.fromJson(e as Map<String, dynamic>))
          .toList(),
      ops: (data['ops'] as List<dynamic>)
          .map((e) => MemberListOp.fromJson(e as Map<String, dynamic>))
          .toList(),
      ranges: (data['ranges'] as List<dynamic>?)
          ?.map(
            (e) => (e as List<dynamic>).map((v) => (v as num).toInt()).toList(),
          )
          .toList(),
      version: (data['version'] as num?)?.toInt(),
      base: (data['base'] as num?)?.toInt(),
      steps: (data['steps'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      digest: (data['digest'] as num?)?.toInt(),
    );
  }

  CallCreateEvent _parseCallCreate(Map<String, dynamic> data) {
    return CallCreateEvent(
      channelId: data['channel_id'] as String,
      messageId: data['message_id'] as String?,
      region: data['region'] as String?,
      voiceStates: (data['voice_states'] as List<dynamic>?)
          ?.map((e) => VoiceState.fromJson(e as Map<String, dynamic>))
          .toList(),
      ringing: (data['ringing'] as List<dynamic>?)?.cast<String>(),
    );
  }

  CallUpdateEvent _parseCallUpdate(Map<String, dynamic> data) {
    return CallUpdateEvent(
      channelId: data['channel_id'] as String,
      messageId: data['message_id'] as String?,
      region: data['region'] as String?,
      ringing: (data['ringing'] as List<dynamic>?)?.cast<String>(),
      voiceStates: (data['voice_states'] as List<dynamic>?)
          ?.map((e) => VoiceState.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  PassiveUpdatesEvent _parsePassiveUpdates(Map<String, dynamic> data) {
    final channelsRaw = data['channels'] as Map<String, dynamic>? ?? {};
    return PassiveUpdatesEvent(
      guildId: data['guild_id'] as String,
      channels: channelsRaw.map((key, value) => MapEntry(key, value as String)),
      voiceStates: (data['voice_states'] as List<dynamic>?)
          ?.map((e) => VoiceState.fromJson(e as Map<String, dynamic>))
          .toList(),
      stageCounts: (data['stage_counts'] as List<dynamic>?)
          ?.map((e) => GatewayStageCounts.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  StageAudienceListUpdateEvent _parseStageAudienceListUpdate(
    Map<String, dynamic> data,
  ) {
    final List<GatewayStageAudienceOp> ops = <GatewayStageAudienceOp>[];
    for (final Object? raw in data['ops'] as List<dynamic>? ?? const []) {
      if (raw is! Map<String, dynamic>) {
        continue;
      }
      final GatewayStageAudienceOp? op = GatewayStageAudienceOp.fromJson(raw);
      if (op != null) {
        ops.add(op);
      }
    }
    return StageAudienceListUpdateEvent(
      guildId: data['guild_id'] as String,
      channelId: data['channel_id'] as String,
      count: (data['count'] as num?)?.toInt() ?? 0,
      ops: ops,
    );
  }
}

String? _snowflakeId(Object? value) {
  if (value is String) {
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
  if (value is int) {
    return value.toString();
  }
  if (value is BigInt) {
    return value.toString();
  }
  return null;
}

class _DropCounter {
  int count = 0;
}
