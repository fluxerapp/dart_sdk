// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_response_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageResponseSchema _$MessageResponseSchemaFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'MessageResponseSchema',
  json,
  ($checkedConvert) {
    final val = MessageResponseSchema(
      id: $checkedConvert('id', (v) => v as SnowflakeStringType? ?? ''),
      channelId: $checkedConvert(
        'channel_id',
        (v) => v as SnowflakeStringType? ?? '',
      ),
      author: $checkedConvert(
        'author',
        (v) => v == null
            ? _$missingUserPartialResponse()
            : UserPartialResponse.fromJson(v as Map<String, dynamic>),
      ),
      type: $checkedConvert(
        'type',
        (v) => v == null
            ? MessageType.$unknown
            : MessageType.fromJson((v as num).toInt()),
      ),
      flags: $checkedConvert('flags', (v) => (v as num?)?.toInt() ?? 0),
      content: $checkedConvert('content', (v) => v as String? ?? ''),
      timestamp: $checkedConvert(
        'timestamp',
        (v) => v == null ? _$missingDateTime() : DateTime.parse(v as String),
      ),
      pinned: $checkedConvert('pinned', (v) => v as bool? ?? false),
      mentionEveryone: $checkedConvert(
        'mention_everyone',
        (v) => v as bool? ?? false,
      ),
      tts: $checkedConvert('tts', (v) => v as bool? ?? false),
      mentions: $checkedConvert(
        'mentions',
        (v) =>
            (v as List<dynamic>?)
                ?.map(
                  (e) =>
                      UserPartialResponse.fromJson(e as Map<String, dynamic>),
                )
                .toList() ??
            [],
      ),
      mentionRoles: $checkedConvert(
        'mention_roles',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      ),
      webhookId: $checkedConvert(
        'webhook_id',
        (v) => v as SnowflakeStringType?,
      ),
      editedTimestamp: $checkedConvert(
        'edited_timestamp',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      mentionChannels: $checkedConvert(
        'mention_channels',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) => MessageChannelMentionResponse.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList(),
      ),
      users: $checkedConvert(
        'users',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) => UserPartialResponse.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      embeds: $checkedConvert(
        'embeds',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) => MessageEmbedResponse.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      poll: $checkedConvert(
        'poll',
        (v) => v == null
            ? null
            : MessagePollResponse.fromJson(v as Map<String, dynamic>),
      ),
      attachments: $checkedConvert(
        'attachments',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) =>
                  MessageAttachmentResponse.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      stickers: $checkedConvert(
        'stickers',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) => MessageStickerResponse.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      reactions: $checkedConvert(
        'reactions',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) =>
                  MessageReactionResponse.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      messageReference: $checkedConvert(
        'message_reference',
        (v) => v == null
            ? null
            : MessageResponseSchemaMessageReference.fromJson(
                v as Map<String, dynamic>,
              ),
      ),
      messageSnapshots: $checkedConvert(
        'message_snapshots',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) =>
                  MessageSnapshotResponse.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      nonce: $checkedConvert('nonce', (v) => v as String?),
      call: $checkedConvert(
        'call',
        (v) => v == null
            ? null
            : MessageResponseSchemaCall.fromJson(v as Map<String, dynamic>),
      ),
      thread: $checkedConvert(
        'thread',
        (v) => v == null
            ? null
            : ThreadChannelResponse.fromJson(v as Map<String, dynamic>),
      ),
      saved: $checkedConvert('saved', (v) => v as bool?),
      referencedMessage: $checkedConvert(
        'referenced_message',
        (v) => v == null
            ? null
            : MessageResponseSchemaReferencedMessage.fromJson(
                v as Map<String, dynamic>,
              ),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'channelId': 'channel_id',
    'mentionEveryone': 'mention_everyone',
    'mentionRoles': 'mention_roles',
    'webhookId': 'webhook_id',
    'editedTimestamp': 'edited_timestamp',
    'mentionChannels': 'mention_channels',
    'messageReference': 'message_reference',
    'messageSnapshots': 'message_snapshots',
    'referencedMessage': 'referenced_message',
  },
);

Map<String, dynamic> _$MessageResponseSchemaToJson(
  MessageResponseSchema instance,
) => <String, dynamic>{
  'id': instance.id,
  'channel_id': instance.channelId,
  'author': instance.author,
  'webhook_id': ?instance.webhookId,
  'type': instance.type,
  'flags': instance.flags,
  'content': instance.content,
  'timestamp': instance.timestamp.toIso8601String(),
  'edited_timestamp': ?instance.editedTimestamp?.toIso8601String(),
  'pinned': instance.pinned,
  'mention_everyone': instance.mentionEveryone,
  'tts': instance.tts,
  'mentions': instance.mentions,
  'mention_roles': instance.mentionRoles,
  'mention_channels': ?instance.mentionChannels,
  'users': ?instance.users,
  'embeds': ?instance.embeds,
  'poll': ?instance.poll,
  'attachments': ?instance.attachments,
  'stickers': ?instance.stickers,
  'reactions': ?instance.reactions,
  'message_reference': ?instance.messageReference,
  'message_snapshots': ?instance.messageSnapshots,
  'nonce': ?instance.nonce,
  'call': ?instance.call,
  'thread': ?instance.thread,
  'saved': ?instance.saved,
  'referenced_message': ?instance.referencedMessage,
};
