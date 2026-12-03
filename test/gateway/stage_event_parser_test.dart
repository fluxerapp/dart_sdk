import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_dart/gateway_client/event_parser.dart';
import 'package:test/test.dart';

void main() {
  const EventParser parser = EventParser();

  test('parses stage instance, counts and queued join events', () {
    final GatewayEvent created = parser.parse('STAGE_INSTANCE_CREATE', {
      'id': 's1',
      'guild_id': 'g1',
      'channel_id': 'c1',
      'topic': 'Town hall',
      'privacy_level': 2,
    });
    expect(created, isA<StageInstanceCreateEvent>());
    expect((created as StageInstanceCreateEvent).instance.topic, 'Town hall');

    final GatewayEvent counts = parser.parse('STAGE_COUNTS_UPDATE', {
      'guild_id': 'g1',
      'channel_id': 'c1',
      'listener_count': 40,
      'speaker_count': 2,
      'request_count': 3,
      'video_enabled': false,
    });
    expect(counts, isA<StageCountsUpdateEvent>());
    expect((counts as StageCountsUpdateEvent).counts.videoEnabled, isFalse);

    final GatewayEvent queued = parser.parse('VOICE_JOIN_QUEUED', {
      'guild_id': 'g1',
      'channel_id': 'c1',
      'retry_after_ms': 1500,
    });
    expect((queued as VoiceJoinQueuedEvent).retryAfterMs, 1500);
  });

  test('parses flat audience rows from SYNC ops', () {
    final GatewayEvent event = parser.parse('STAGE_AUDIENCE_LIST_UPDATE', {
      'guild_id': 'g1',
      'channel_id': 'c1',
      'count': 2,
      'ops': [
        {
          'op': 'SYNC',
          'range': [0, 99],
          'items': [
            {
              'user_id': 'u1',
              'connection_id': 'conn1',
              'suppress': true,
              'request_to_speak_timestamp': '2026-12-01T10:00:00.000Z',
              'user': {'username': 'alice', 'global_name': 'Alice'},
              'nick': 'Al',
            },
            {
              'user_id': 'u2',
              'connection_id': 'conn2',
              'suppress': false,
              'moderator': true,
              'user': <String, dynamic>{},
            },
          ],
        },
        {'op': 'INSERT', 'index': 1},
      ],
    });
    expect(event, isA<StageAudienceListUpdateEvent>());
    final StageAudienceListUpdateEvent update =
        event as StageAudienceListUpdateEvent;
    expect(update.ops, hasLength(1));
    final GatewayStageAudienceSyncOp sync =
        update.ops.single as GatewayStageAudienceSyncOp;
    expect(sync.start, 0);
    expect(sync.end, 99);
    final GatewayStageAudienceRow first = sync.items.first;
    expect(first.requestToSpeakTimestamp, '2026-12-01T10:00:00.000Z');
    expect(first.user.username, 'alice');
    expect(first.nick, 'Al');
    expect(first.moderator, isFalse);
    final GatewayStageAudienceRow second = sync.items.last;
    expect(second.suppress, isFalse);
    expect(second.moderator, isTrue);
    expect(second.user.username, isNull);
  });

  test('reads stage support from READY-adjacent payloads', () {
    final GatewayEvent passive = parser.parse('PASSIVE_UPDATES', {
      'guild_id': 'g1',
      'channels': <String, dynamic>{},
      'stage_counts': [
        {
          'channel_id': 'c1',
          'listener_count': 5,
          'speaker_count': 1,
          'request_count': 0,
        },
      ],
    });
    expect((passive as PassiveUpdatesEvent).stageCounts, hasLength(1));
  });
}
