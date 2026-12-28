// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_join_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoiceJoinResponse _$VoiceJoinResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'VoiceJoinResponse',
      json,
      ($checkedConvert) {
        final val = VoiceJoinResponse(
          serverId: $checkedConvert('server_id', (v) => v as String? ?? ''),
          regionId: $checkedConvert('region_id', (v) => v as String? ?? ''),
          endpoint: $checkedConvert('endpoint', (v) => v as String? ?? ''),
          webhookUrl: $checkedConvert('webhook_url', (v) => v as String? ?? ''),
          nodeUrl: $checkedConvert('node_url', (v) => v as String? ?? ''),
          turnServers: $checkedConvert(
            'turn_servers',
            (v) =>
                (v as List<dynamic>?)
                    ?.map(
                      (e) =>
                          VoiceTurnServer.fromJson(e as Map<String, dynamic>),
                    )
                    .toList() ??
                [],
          ),
          eventsUrl: $checkedConvert('events_url', (v) => v as String?),
          directTurn: $checkedConvert(
            'direct_turn',
            (v) => v == null
                ? null
                : VoiceDirectTurn.fromJson(v as Map<String, dynamic>),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'serverId': 'server_id',
        'regionId': 'region_id',
        'webhookUrl': 'webhook_url',
        'nodeUrl': 'node_url',
        'turnServers': 'turn_servers',
        'eventsUrl': 'events_url',
        'directTurn': 'direct_turn',
      },
    );

Map<String, dynamic> _$VoiceJoinResponseToJson(VoiceJoinResponse instance) =>
    <String, dynamic>{
      'server_id': instance.serverId,
      'region_id': instance.regionId,
      'endpoint': instance.endpoint,
      'webhook_url': instance.webhookUrl,
      'events_url': ?instance.eventsUrl,
      'node_url': instance.nodeUrl,
      'turn_servers': instance.turnServers,
      'direct_turn': ?instance.directTurn,
    };
