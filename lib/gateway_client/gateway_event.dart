import 'package:fluxer_dart/gateway_client/gateway_types.dart';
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
import 'package:fluxer_dart/models/soundboard_sound_response.dart';
import 'package:fluxer_dart/models/thread_member_response.dart';
import 'package:fluxer_dart/models/user_partial_response.dart';
import 'package:fluxer_dart/models/user_private_response.dart';
import 'package:fluxer_dart/models/user_guild_settings_response.dart';
import 'package:fluxer_dart/models/user_settings_response.dart';
import 'package:fluxer_dart/models/web_authn_credential_response.dart';

sealed class GatewayEvent {
  const GatewayEvent();
}

class ReadyEvent extends GatewayEvent {
  const ReadyEvent({
    required this.sessionId,
    required this.user,
    this.guilds = const <GuildCreateData>[],
    this.unavailableGuilds = const <ReadyUnavailableGuild>[],
    required this.privateChannels,
    required this.relationships,
    required this.readStates,
    required this.presences,
    this.userSettings,
    this.userGuildSettings,
    this.notes,
    this.countryCode,
    this.pinnedDms,
    this.favoriteMemes,
    this.users,
    this.authSessionIdHash,
    this.staticClientSessionId,
    this.rtcRegions,
    this.webauthnCredentials,
    this.latitude,
    this.longitude,
    this.droppedItems = 0,
    this.prepared,
    this.stageChannels = false,
    this.favorites,
  });

  final String sessionId;
  final UserPrivateResponse user;

  final List<GuildCreateData> guilds;
  final List<ReadyUnavailableGuild> unavailableGuilds;
  final List<ChannelResponse> privateChannels;
  final List<RelationshipResponse> relationships;
  final UserSettingsResponse? userSettings;
  final List<UserGuildSettingsResponse>? userGuildSettings;
  final List<GatewayReadState> readStates;
  final List<Map<String, dynamic>> presences;
  final Map<String, String>? notes;
  final String? countryCode;
  final List<String>? pinnedDms;
  final List<Map<String, dynamic>>? favoriteMemes;
  final List<Map<String, dynamic>>? users;
  final String? authSessionIdHash;
  final String? staticClientSessionId;
  final List<Map<String, dynamic>>? rtcRegions;
  final List<WebAuthnCredentialResponse>? webauthnCredentials;
  final String? latitude;
  final String? longitude;
  final int droppedItems;
  final Object? prepared;
  final bool stageChannels;
  final FavoritesStateResponse? favorites;

  ReadyEvent withPrepared(Object? prepared) => ReadyEvent(
    sessionId: sessionId,
    user: user,
    guilds: guilds,
    unavailableGuilds: unavailableGuilds,
    privateChannels: privateChannels,
    relationships: relationships,
    readStates: readStates,
    presences: presences,
    userSettings: userSettings,
    userGuildSettings: userGuildSettings,
    notes: notes,
    countryCode: countryCode,
    pinnedDms: pinnedDms,
    favoriteMemes: favoriteMemes,
    users: users,
    authSessionIdHash: authSessionIdHash,
    staticClientSessionId: staticClientSessionId,
    rtcRegions: rtcRegions,
    webauthnCredentials: webauthnCredentials,
    latitude: latitude,
    longitude: longitude,
    droppedItems: droppedItems,
    prepared: prepared,
    stageChannels: stageChannels,
    favorites: favorites,
  );
}

class ResumedEvent extends GatewayEvent {
  const ResumedEvent();
}

class UserUpdateEvent extends GatewayEvent {
  const UserUpdateEvent({required this.user});

  final UserPrivateResponse user;
}

class UserSettingsUpdateEvent extends GatewayEvent {
  const UserSettingsUpdateEvent({required this.settings, required this.data});

  final UserSettingsResponse settings;
  final Map<String, dynamic> data;
}

class UserGuildSettingsUpdateEvent extends GatewayEvent {
  const UserGuildSettingsUpdateEvent({
    required this.guildId,
    required this.data,
  });

  final String? guildId;
  final Map<String, dynamic> data;
}

class UserPinnedDmsUpdateEvent extends GatewayEvent {
  const UserPinnedDmsUpdateEvent({required this.pinnedDmChannelIds});

  final List<String> pinnedDmChannelIds;
}

class UserNoteUpdateEvent extends GatewayEvent {
  const UserNoteUpdateEvent({required this.userId, this.note});

  final String userId;
  final String? note;
}

class UserConnectionsUpdateEvent extends GatewayEvent {
  const UserConnectionsUpdateEvent({required this.data});

  final Map<String, dynamic> data;
}

class WebauthnCredentialsUpdateEvent extends GatewayEvent {
  const WebauthnCredentialsUpdateEvent({required this.credentials});

  final List<WebAuthnCredentialResponse> credentials;
}

class AuthSessionChangeEvent extends GatewayEvent {
  const AuthSessionChangeEvent({this.newToken, this.newAuthSessionIdHash});

  final String? newToken;
  final String? newAuthSessionIdHash;
}

class MessageCreateEvent extends GatewayEvent {
  const MessageCreateEvent({
    required this.message,
    this.guildId,
    this.channelType,
    this.member,
    this.mentionMembers = const <GuildMemberResponse>[],
  });

  final MessageResponseSchema message;
  final String? guildId;
  final int? channelType;
  final GuildMemberResponse? member;
  final List<GuildMemberResponse> mentionMembers;
}

class MessageUpdateEvent extends GatewayEvent {
  const MessageUpdateEvent({
    required this.message,
    this.guildId,
    this.member,
    this.mentionMembers = const <GuildMemberResponse>[],
  });

  final MessageResponseSchema message;
  final String? guildId;
  final GuildMemberResponse? member;
  final List<GuildMemberResponse> mentionMembers;
}

class MessageDeleteEvent extends GatewayEvent {
  const MessageDeleteEvent({
    required this.channelId,
    required this.messageId,
    this.guildId,
  });

  final String channelId;
  final String messageId;
  final String? guildId;
}

class MessageDeleteBulkEvent extends GatewayEvent {
  const MessageDeleteBulkEvent({
    required this.channelId,
    required this.ids,
    this.guildId,
  });

  final String channelId;
  final List<String> ids;
  final String? guildId;
}

class MessageAckEvent extends GatewayEvent {
  const MessageAckEvent({
    required this.channelId,
    required this.messageId,
    this.mentionCount,
    this.manual,
    this.version,
    this.flags,
  });

  final String channelId;
  final String messageId;
  final int? mentionCount;
  final bool? manual;
  final String? version;
  final int? flags;
}

class ReactionEmoji {
  const ReactionEmoji({required this.name, this.id, this.animated = false});

  final String name;
  final String? id;
  final bool animated;

  factory ReactionEmoji.fromJson(Map<String, dynamic> json) {
    return ReactionEmoji(
      name: json['name'] as String,
      id: json['id'] as String?,
      animated: json['animated'] as bool? ?? false,
    );
  }
}

class MessageReactionAddEvent extends GatewayEvent {
  const MessageReactionAddEvent({
    required this.channelId,
    required this.messageId,
    required this.userId,
    required this.emoji,
    this.guildId,
    this.member,
  });

  final String channelId;
  final String messageId;
  final String userId;
  final ReactionEmoji emoji;
  final String? guildId;
  final GuildMemberResponse? member;
}

class MessageReactionRemoveEvent extends GatewayEvent {
  const MessageReactionRemoveEvent({
    required this.channelId,
    required this.messageId,
    required this.userId,
    required this.emoji,
    this.guildId,
    this.member,
  });

  final String channelId;
  final String messageId;
  final String userId;
  final ReactionEmoji emoji;
  final String? guildId;
  final GuildMemberResponse? member;
}

class MessageReactionRemoveAllEvent extends GatewayEvent {
  const MessageReactionRemoveAllEvent({
    required this.channelId,
    required this.messageId,
    this.guildId,
  });

  final String channelId;
  final String messageId;
  final String? guildId;
}

class MessageReactionRemoveEmojiEvent extends GatewayEvent {
  const MessageReactionRemoveEmojiEvent({
    required this.channelId,
    required this.messageId,
    required this.emoji,
    this.guildId,
  });

  final String channelId;
  final String messageId;
  final ReactionEmoji emoji;
  final String? guildId;
}

class MessageReactionAddManyEvent extends GatewayEvent {
  const MessageReactionAddManyEvent({
    required this.channelId,
    required this.messageId,
    required this.reactions,
    this.guildId,
  });

  final String channelId;
  final String messageId;
  final List<Map<String, dynamic>> reactions;
  final String? guildId;
}

class GatewayPollVote {
  const GatewayPollVote({this.answerId, this.userId});

  final int? answerId;
  final String? userId;

  factory GatewayPollVote.fromJson(Map<String, dynamic> json) {
    return GatewayPollVote(
      answerId: (json['answer_id'] as num?)?.toInt(),
      userId: json['user_id'] as String?,
    );
  }
}

class MessagePollVoteAddEvent extends GatewayEvent {
  const MessagePollVoteAddEvent({
    required this.channelId,
    required this.messageId,
    required this.vote,
    this.guildId,
  });

  final String channelId;
  final String messageId;
  final GatewayPollVote vote;
  final String? guildId;
}

class MessagePollVoteRemoveEvent extends GatewayEvent {
  const MessagePollVoteRemoveEvent({
    required this.channelId,
    required this.messageId,
    required this.vote,
    this.guildId,
  });

  final String channelId;
  final String messageId;
  final GatewayPollVote vote;
  final String? guildId;
}

class MessagePollVoteAddManyEvent extends GatewayEvent {
  const MessagePollVoteAddManyEvent({
    required this.channelId,
    required this.messageId,
    required this.votes,
    this.guildId,
  });

  final String channelId;
  final String messageId;
  final List<GatewayPollVote> votes;
  final String? guildId;
}

class MessagePollVoteRemoveManyEvent extends GatewayEvent {
  const MessagePollVoteRemoveManyEvent({
    required this.channelId,
    required this.messageId,
    required this.votes,
    this.guildId,
  });

  final String channelId;
  final String messageId;
  final List<GatewayPollVote> votes;
  final String? guildId;
}

class MessagePollOwnVotesUpdateEvent extends GatewayEvent {
  const MessagePollOwnVotesUpdateEvent({
    required this.channelId,
    required this.messageId,
    required this.answerIds,
    this.guildId,
  });

  final String channelId;
  final String messageId;
  final List<int> answerIds;
  final String? guildId;
}

class ChannelCreateEvent extends GatewayEvent {
  const ChannelCreateEvent({required this.channel});

  final ChannelResponse channel;
}

class ChannelUpdateEvent extends GatewayEvent {
  const ChannelUpdateEvent({required this.channel});

  final ChannelResponse channel;
}

class ChannelDeleteEvent extends GatewayEvent {
  const ChannelDeleteEvent({required this.channelId, this.guildId});

  final String channelId;
  final String? guildId;
}

class ChannelUpdateBulkEvent extends GatewayEvent {
  const ChannelUpdateBulkEvent({required this.channels});

  final List<ChannelResponse> channels;
}

class ChannelPinsUpdateEvent extends GatewayEvent {
  const ChannelPinsUpdateEvent({
    required this.channelId,
    this.guildId,
    this.lastPinTimestamp,
  });

  final String channelId;
  final String? guildId;
  final String? lastPinTimestamp;
}

class ChannelPinsAckEvent extends GatewayEvent {
  const ChannelPinsAckEvent({required this.channelId, this.timestamp});

  final String channelId;
  final String? timestamp;
}

class ChannelRecipientAddEvent extends GatewayEvent {
  const ChannelRecipientAddEvent({required this.channelId, required this.user});

  final String channelId;
  final UserPartialResponse user;
}

class ChannelRecipientRemoveEvent extends GatewayEvent {
  const ChannelRecipientRemoveEvent({
    required this.channelId,
    required this.user,
  });

  final String channelId;
  final UserPartialResponse user;
}

class PassiveUpdatesEvent extends GatewayEvent {
  const PassiveUpdatesEvent({
    required this.guildId,
    required this.channels,
    this.voiceStates,
    this.stageCounts,
  });

  final String guildId;
  final Map<String, String> channels;
  final List<VoiceState>? voiceStates;
  final List<GatewayStageCounts>? stageCounts;
}

class ThreadCreateEvent extends GatewayEvent {
  const ThreadCreateEvent({required this.channel, this.newlyCreated = false});

  final ChannelResponse channel;
  final bool newlyCreated;
}

class ThreadUpdateEvent extends GatewayEvent {
  const ThreadUpdateEvent({required this.channel});

  final ChannelResponse channel;
}

class ThreadDeleteEvent extends GatewayEvent {
  const ThreadDeleteEvent({
    required this.id,
    required this.guildId,
    required this.parentId,
    required this.type,
  });

  final String id;
  final String guildId;
  final String parentId;
  final ChannelType type;
}

class ThreadListSyncEvent extends GatewayEvent {
  const ThreadListSyncEvent({
    required this.guildId,
    required this.threads,
    required this.members,
    this.channelIds,
  });

  final String guildId;
  final List<String>? channelIds;
  final List<ChannelResponse> threads;
  final List<ThreadMemberResponse> members;
}

class ThreadMemberUpdateEvent extends GatewayEvent {
  const ThreadMemberUpdateEvent({required this.guildId, required this.member});

  final String guildId;
  final ThreadMemberResponse member;
}

class ThreadMembersUpdateEvent extends GatewayEvent {
  const ThreadMembersUpdateEvent({
    required this.id,
    required this.guildId,
    required this.memberCount,
    this.addedMembers,
    this.removedMemberIds,
  });

  final String id;
  final String guildId;
  final int memberCount;
  final List<ThreadMemberEntry>? addedMembers;
  final List<String>? removedMemberIds;
}

class ThreadMemberListUpdateEvent extends GatewayEvent {
  const ThreadMemberListUpdateEvent({
    required this.guildId,
    required this.threadId,
    required this.members,
  });

  final String guildId;
  final String threadId;
  final List<ThreadMemberEntry> members;
}

class ForumUnreadsEvent extends GatewayEvent {
  const ForumUnreadsEvent({
    required this.guildId,
    required this.channelId,
    required this.threads,
  });

  final String guildId;
  final String channelId;
  final List<ForumUnreadEntry> threads;
}

class GuildCreateEvent extends GatewayEvent {
  const GuildCreateEvent({required this.guild});

  final GuildCreateData guild;
}

class GuildUpdateEvent extends GatewayEvent {
  const GuildUpdateEvent({required this.guild});

  final GuildCreateData guild;
}

class GuildDeleteEvent extends GatewayEvent {
  const GuildDeleteEvent({
    required this.guildId,
    this.unavailable = false,
    this.unavailableHidden = false,
  });

  final String guildId;
  final bool unavailable;
  final bool unavailableHidden;
}

class GuildRoleCreateEvent extends GatewayEvent {
  const GuildRoleCreateEvent({required this.guildId, required this.role});

  final String guildId;
  final GuildRoleResponse role;
}

class GuildRoleUpdateEvent extends GatewayEvent {
  const GuildRoleUpdateEvent({required this.guildId, required this.role});

  final String guildId;
  final GuildRoleResponse role;
}

class GuildRoleDeleteEvent extends GatewayEvent {
  const GuildRoleDeleteEvent({required this.guildId, required this.roleId});

  final String guildId;
  final String roleId;
}

class GuildRoleUpdateBulkEvent extends GatewayEvent {
  const GuildRoleUpdateBulkEvent({required this.guildId, required this.roles});

  final String guildId;
  final List<GuildRoleResponse> roles;
}

class GuildBanAddEvent extends GatewayEvent {
  const GuildBanAddEvent({required this.guildId, required this.userId});

  final String guildId;
  final String userId;
}

class GuildAuditLogEntryCreateEvent extends GatewayEvent {
  const GuildAuditLogEntryCreateEvent({
    required this.guildId,
    required this.entry,
  });

  final String guildId;
  final GuildAuditLogEntryResponse entry;
}

class RateLimitedEvent extends GatewayEvent {
  const RateLimitedEvent({
    required this.opcode,
    required this.retryAfter,
    this.meta = const <String, Object?>{},
  });

  final int opcode;
  final Duration retryAfter;
  final Map<String, Object?> meta;

  String? get guildId => meta['guild_id'] as String?;

  String? get nonce => meta['nonce'] as String?;
}

class GuildBanRemoveEvent extends GatewayEvent {
  const GuildBanRemoveEvent({required this.guildId, required this.userId});

  final String guildId;
  final String userId;
}

class GuildEmojisUpdateEvent extends GatewayEvent {
  const GuildEmojisUpdateEvent({required this.guildId, required this.emojis});

  final String guildId;
  final List<GuildEmojiResponse> emojis;
}

class GuildStickersUpdateEvent extends GatewayEvent {
  const GuildStickersUpdateEvent({
    required this.guildId,
    required this.stickers,
  });

  final String guildId;
  final List<GuildStickerResponse> stickers;
}

class GuildSyncEvent extends GatewayEvent {
  const GuildSyncEvent({required this.guild});

  final GuildCreateData guild;
}

class GuildMembersChunkEvent extends GatewayEvent {
  const GuildMembersChunkEvent({
    required this.guildId,
    required this.members,
    required this.chunkIndex,
    required this.chunkCount,
    this.presences,
    this.nonce,
  });

  final String guildId;
  final List<GuildMemberResponse> members;
  final int chunkIndex;
  final int chunkCount;
  final List<Map<String, dynamic>>? presences;
  final String? nonce;
}

class GuildMemberListUpdateEvent extends GatewayEvent {
  const GuildMemberListUpdateEvent({
    required this.guildId,
    required this.id,
    this.channelId,
    required this.memberCount,
    required this.onlineCount,
    required this.groups,
    required this.ops,
    this.ranges,
    this.version,
    this.base,
    this.steps,
    this.digest,
  });

  final String guildId;
  final String id;
  final String? channelId;
  final int memberCount;
  final int onlineCount;
  final List<MemberListGroup> groups;
  final List<MemberListOp> ops;
  final List<List<int>>? ranges;
  final int? version;
  final int? base;
  final List<int>? steps;
  final int? digest;

  bool get isOrdered => version != null;
}

class GuildMemberAddEvent extends GatewayEvent {
  const GuildMemberAddEvent({required this.guildId, required this.member});

  final String guildId;
  final GuildMemberResponse member;
}

class GuildMemberUpdateEvent extends GatewayEvent {
  const GuildMemberUpdateEvent({required this.guildId, required this.member});

  final String guildId;
  final GuildMemberResponse member;
}

class GuildMemberRemoveEvent extends GatewayEvent {
  const GuildMemberRemoveEvent({required this.guildId, required this.userId});

  final String guildId;
  final String userId;
}

class PresenceUpdateEvent extends GatewayEvent {
  const PresenceUpdateEvent({
    required this.userId,
    required this.status,
    this.customStatus,
    this.mobile = false,
    this.user,
  });

  final String userId;
  final String status;
  final String? customStatus;
  final bool mobile;
  final UserPartialResponse? user;
}

class PresenceUpdateBulkEvent extends GatewayEvent {
  const PresenceUpdateBulkEvent({required this.presences, this.guildId});

  final List<Map<String, dynamic>> presences;
  final String? guildId;
}

class TypingStartEvent extends GatewayEvent {
  const TypingStartEvent({
    required this.channelId,
    required this.userId,
    required this.timestamp,
    this.member,
    this.guildId,
  });

  final String channelId;
  final String userId;
  final DateTime timestamp;
  final GuildMemberResponse? member;
  final String? guildId;
}

class VoiceStateUpdateEvent extends GatewayEvent {
  const VoiceStateUpdateEvent({required this.state, this.member});

  final VoiceState state;
  final GuildMemberResponse? member;
}

class VoiceServerUpdateEvent extends GatewayEvent {
  const VoiceServerUpdateEvent({
    required this.token,
    required this.endpoint,
    required this.connectionId,
    this.guildId,
    this.channelId,
    this.e2eeKey,
    this.room,
  });

  final String token;
  final String endpoint;
  final String connectionId;
  final String? guildId;
  final String? channelId;
  final String? e2eeKey;
  final String? room;
}

class VoiceIceServer {
  const VoiceIceServer({required this.urls});

  final List<String> urls;
}

class VoiceServerP2pUpdateEvent extends GatewayEvent {
  const VoiceServerP2pUpdateEvent({
    required this.connectionId,
    required this.iceServers,
    this.guildId,
    this.channelId,
  });

  final String connectionId;
  final List<VoiceIceServer> iceServers;
  final String? guildId;
  final String? channelId;
}

class VoiceServerFluxerUpdateEvent extends GatewayEvent {
  const VoiceServerFluxerUpdateEvent({
    required this.token,
    required this.endpoint,
    required this.connectionId,
    this.regionId,
    this.guildId,
    this.channelId,
  });

  final String token;
  final String? endpoint;
  final String connectionId;
  final String? regionId;
  final String? guildId;
  final String? channelId;
}

class StreamCreateEvent extends GatewayEvent {
  const StreamCreateEvent({
    required this.streamKey,
    required this.rtcServerId,
    required this.rtcChannelId,
    required this.viewerIds,
    required this.paused,
  });

  final String streamKey;
  final String rtcServerId;
  final String rtcChannelId;
  final List<String> viewerIds;
  final bool paused;
}

class StreamServerUpdateEvent extends GatewayEvent {
  const StreamServerUpdateEvent({
    required this.streamKey,
    required this.token,
    required this.endpoint,
    this.guildId,
  });

  final String streamKey;
  final String token;
  final String? endpoint;
  final String? guildId;
}

class StreamDeleteEvent extends GatewayEvent {
  const StreamDeleteEvent({
    required this.streamKey,
    required this.reason,
    this.unavailable = false,
  });

  final String streamKey;
  final String reason;
  final bool unavailable;
}

class VoiceSignalEvent extends GatewayEvent {
  const VoiceSignalEvent({
    required this.channelId,
    required this.from,
    required this.userId,
    required this.data,
    this.guildId,
  });

  final String channelId;
  final String from;
  final String userId;
  final Map<String, dynamic> data;
  final String? guildId;
}

class EntranceSoundPlayEvent extends GatewayEvent {
  const EntranceSoundPlayEvent({
    required this.userId,
    required this.channelId,
    required this.soundId,
    required this.hash,
    required this.url,
    required this.durationMs,
    required this.contentType,
    this.guildId,
  });

  final String userId;
  final String channelId;
  final String soundId;
  final String hash;
  final String url;
  final int durationMs;
  final String contentType;
  final String? guildId;
}

class GuildSoundboardSoundUpsertEvent extends GatewayEvent {
  const GuildSoundboardSoundUpsertEvent({
    required this.guildId,
    required this.sounds,
    this.enablesSoundboard = false,
  });

  final String guildId;
  final List<SoundboardSoundResponse> sounds;
  final bool enablesSoundboard;
}

class GuildSoundboardSoundDeleteEvent extends GatewayEvent {
  const GuildSoundboardSoundDeleteEvent({
    required this.guildId,
    required this.soundId,
  });

  final String guildId;
  final String soundId;
}

class SoundboardSoundsEvent extends GatewayEvent {
  const SoundboardSoundsEvent({required this.guildId, required this.sounds});

  final String guildId;
  final List<SoundboardSoundResponse> sounds;
}

class VoiceChannelEffectEmoji {
  const VoiceChannelEffectEmoji({this.id, this.name, this.animated = false});

  factory VoiceChannelEffectEmoji.fromJson(Map<String, dynamic> json) =>
      VoiceChannelEffectEmoji(
        id: json['id'] as String?,
        name: json['name'] as String?,
        animated: json['animated'] as bool? ?? false,
      );

  final String? id;
  final String? name;
  final bool animated;
}

class VoiceChannelEffectSendEvent extends GatewayEvent {
  const VoiceChannelEffectSendEvent({
    required this.channelId,
    required this.userId,
    this.guildId,
    this.soundId,
    this.soundVolume = 1,
    this.emoji,
    this.animationType,
  });

  final String channelId;
  final String userId;
  final String? guildId;
  final String? soundId;
  final double soundVolume;
  final VoiceChannelEffectEmoji? emoji;
  final int? animationType;
}

class GuildCountEntry {
  const GuildCountEntry({
    required this.guildId,
    required this.memberCount,
    required this.onlineCount,
  });

  final String guildId;
  final int memberCount;
  final int onlineCount;
}

class GuildHealthUpdateEvent extends GatewayEvent {
  const GuildHealthUpdateEvent({required this.guildId, required this.degraded});

  final String guildId;
  final bool degraded;
}

class GuildCountsUpdateEvent extends GatewayEvent {
  const GuildCountsUpdateEvent({required this.counts});

  final List<GuildCountEntry> counts;
}

class ChannelMemberCountEntry {
  const ChannelMemberCountEntry({
    required this.guildId,
    required this.channelId,
    required this.memberCount,
    required this.onlineCount,
  });

  final String guildId;
  final String channelId;
  final int memberCount;
  final int onlineCount;
}

class ChannelMemberCountsUpdateEvent extends GatewayEvent {
  const ChannelMemberCountsUpdateEvent({required this.counts});

  final List<ChannelMemberCountEntry> counts;
}

class CallCreateEvent extends GatewayEvent {
  const CallCreateEvent({
    required this.channelId,
    this.messageId,
    this.region,
    this.voiceStates,
    this.ringing,
  });

  final String channelId;
  final String? messageId;
  final String? region;
  final List<VoiceState>? voiceStates;
  final List<String>? ringing;
}

class CallUpdateEvent extends GatewayEvent {
  const CallUpdateEvent({
    required this.channelId,
    this.messageId,
    this.region,
    this.ringing,
    this.voiceStates,
  });

  final String channelId;
  final String? messageId;
  final String? region;
  final List<String>? ringing;
  final List<VoiceState>? voiceStates;
}

class CallDeleteEvent extends GatewayEvent {
  const CallDeleteEvent({required this.channelId, this.unavailable = false});

  final String channelId;
  final bool unavailable;
}

class RelationshipAddEvent extends GatewayEvent {
  const RelationshipAddEvent({required this.relationship});

  final RelationshipResponse relationship;
}

class RelationshipUpdateEvent extends GatewayEvent {
  const RelationshipUpdateEvent({required this.relationship});

  final RelationshipResponse relationship;
}

class RelationshipRemoveEvent extends GatewayEvent {
  const RelationshipRemoveEvent({required this.userId});

  final String userId;
}

class InviteCreateEvent extends GatewayEvent {
  const InviteCreateEvent({required this.data});

  final Map<String, dynamic> data;
}

class InviteDeleteEvent extends GatewayEvent {
  const InviteDeleteEvent({required this.code, this.guildId});

  final String code;
  final String? guildId;
}

class SavedMessageCreateEvent extends GatewayEvent {
  const SavedMessageCreateEvent({required this.message});

  final MessageResponseSchema message;
}

class SavedMessageDeleteEvent extends GatewayEvent {
  const SavedMessageDeleteEvent({required this.messageId});

  final String messageId;
}

class RecentMentionDeleteEvent extends GatewayEvent {
  const RecentMentionDeleteEvent({required this.messageId});

  final String messageId;
}

class WebhooksUpdateEvent extends GatewayEvent {
  const WebhooksUpdateEvent({required this.channelId, required this.guildId});

  final String channelId;
  final String guildId;
}

class FavoriteMemeCreateEvent extends GatewayEvent {
  const FavoriteMemeCreateEvent({required this.data});

  final Map<String, dynamic> data;
}

class FavoriteMemeUpdateEvent extends GatewayEvent {
  const FavoriteMemeUpdateEvent({required this.data});

  final Map<String, dynamic> data;
}

class FavoriteMemeDeleteEvent extends GatewayEvent {
  const FavoriteMemeDeleteEvent({required this.id});

  final String id;
}

class FavoriteItemCreateEvent extends GatewayEvent {
  const FavoriteItemCreateEvent({required this.item, this.version, this.nonce});

  final FavoriteItemResponse item;
  final String? version;
  final String? nonce;
}

class FavoriteItemUpdateEvent extends GatewayEvent {
  const FavoriteItemUpdateEvent({required this.item, this.version});

  final FavoriteItemResponse item;
  final String? version;
}

class FavoriteItemsUpdateEvent extends GatewayEvent {
  const FavoriteItemsUpdateEvent({required this.items, this.version});

  final List<FavoriteItemResponse> items;
  final String? version;
}

class FavoriteItemDeleteEvent extends GatewayEvent {
  const FavoriteItemDeleteEvent({required this.itemIds, this.version});

  final List<String> itemIds;
  final String? version;
}

class SavedMessageItemCreateEvent extends GatewayEvent {
  const SavedMessageItemCreateEvent({required this.item});

  final SavedMessageItemResponse item;
}

class SavedMessageItemUpdateEvent extends GatewayEvent {
  const SavedMessageItemUpdateEvent({required this.item});

  final SavedMessageItemResponse item;
}

class SavedMessageItemDeleteEvent extends GatewayEvent {
  const SavedMessageItemDeleteEvent({
    required this.itemIds,
    required this.messageIds,
    this.resync = false,
  });

  final List<String> itemIds;
  final List<String> messageIds;
  final bool resync;
}

class FavoritesStateUpdateEvent extends GatewayEvent {
  const FavoritesStateUpdateEvent({required this.state, this.resync = false});

  final FavoritesStateResponse state;
  final bool resync;
}

class SessionsReplaceEvent extends GatewayEvent {
  const SessionsReplaceEvent();
}

class OperatorPassUpdateEvent extends GatewayEvent {
  const OperatorPassUpdateEvent({required this.passes});

  final OperatorPassPassesResponse passes;
}

class StageInstanceCreateEvent extends GatewayEvent {
  const StageInstanceCreateEvent({required this.instance});

  final GatewayStageInstance instance;
}

class StageInstanceUpdateEvent extends GatewayEvent {
  const StageInstanceUpdateEvent({required this.instance});

  final GatewayStageInstance instance;
}

class StageInstanceDeleteEvent extends GatewayEvent {
  const StageInstanceDeleteEvent({required this.instance});

  final GatewayStageInstance instance;
}

class StageCountsUpdateEvent extends GatewayEvent {
  const StageCountsUpdateEvent({required this.guildId, required this.counts});

  final String guildId;
  final GatewayStageCounts counts;
}

class StageAudienceListUpdateEvent extends GatewayEvent {
  const StageAudienceListUpdateEvent({
    required this.guildId,
    required this.channelId,
    required this.count,
    required this.ops,
  });

  final String guildId;
  final String channelId;
  final int count;
  final List<GatewayStageAudienceOp> ops;
}

class StageVoiceStatesSyncEvent extends GatewayEvent {
  const StageVoiceStatesSyncEvent({
    required this.guildId,
    required this.channelId,
    required this.voiceStates,
  });

  final String guildId;
  final String channelId;
  final List<VoiceState> voiceStates;
}

class VoiceJoinQueuedEvent extends GatewayEvent {
  const VoiceJoinQueuedEvent({
    required this.channelId,
    required this.retryAfterMs,
    this.guildId,
  });

  final String? guildId;
  final String channelId;
  final int retryAfterMs;
}

class GatewayErrorEvent extends GatewayEvent {
  const GatewayErrorEvent({
    required this.code,
    required this.message,
    this.fluxerVoice = false,
  });

  final String code;
  final String message;
  final bool fluxerVoice;
}

class UnknownGatewayEvent extends GatewayEvent {
  const UnknownGatewayEvent({
    required this.eventType,
    required this.data,
    this.parseError,
  });

  final String eventType;
  final Map<String, dynamic> data;
  final Object? parseError;
}
