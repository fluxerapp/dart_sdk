// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'json_nullable.dart';

import 'snowflake_type.dart';
import 'stage_instance_privacy_level_schema_input.dart';

part 'stage_instance_create_request.g.dart';

@JsonSerializable(constructor: '_')
class StageInstanceCreateRequest {
  StageInstanceCreateRequest({
    required this.channelId,
    required this.topic,
    this.privacyLevel,
    this.sendStartNotification,
    JsonNullable<SnowflakeType> guildScheduledEventId =
        const JsonNullable<SnowflakeType>.undefined(),
  }) : guildScheduledEventId = guildScheduledEventId,
       guildScheduledEventIdValue = guildScheduledEventId.value,
       _guildScheduledEventIdPresent = guildScheduledEventId.isPresent;

  const StageInstanceCreateRequest._({
    required this.channelId,
    required this.topic,
    this.privacyLevel,
    this.sendStartNotification,
    this.guildScheduledEventIdValue,
  }) : guildScheduledEventId = const JsonNullable<SnowflakeType>.undefined(),
       _guildScheduledEventIdPresent = false;
  factory StageInstanceCreateRequest.patch(Map<String, Object?> json) =>
      StageInstanceCreateRequest.fromJson(json);

  factory StageInstanceCreateRequest.fromJson(Map<String, Object?> json) {
    final value = _$StageInstanceCreateRequestFromJson(json);
    return StageInstanceCreateRequest(
      channelId: value.channelId,
      topic: value.topic,
      privacyLevel: value.privacyLevel,
      sendStartNotification: value.sendStartNotification,
      guildScheduledEventId: json.containsKey('guild_scheduled_event_id')
          ? JsonNullable<SnowflakeType>.of(value.guildScheduledEventIdValue)
          : const JsonNullable<SnowflakeType>.undefined(),
    );
  }

  /// The ID of the stage channel
  @JsonKey(name: 'channel_id', defaultValue: '')
  final SnowflakeType channelId;

  /// The topic of the stage (1-120 characters)
  @JsonKey(defaultValue: '')
  final String topic;

  /// Who can see the stage. Only GUILD_ONLY (2) is supported
  @JsonKey(includeIfNull: false, name: 'privacy_level')
  final StageInstancePrivacyLevelSchemaInput? privacyLevel;

  /// Whether @everyone is notified that the stage started. Needs MENTION_EVERYONE
  @JsonKey(includeIfNull: false, name: 'send_start_notification')
  final bool? sendStartNotification;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<SnowflakeType> guildScheduledEventId;
  @JsonKey(includeIfNull: false, name: 'guild_scheduled_event_id')
  final SnowflakeType? guildScheduledEventIdValue;
  final bool _guildScheduledEventIdPresent;

  Map<String, Object?> toJson() {
    final json = _$StageInstanceCreateRequestToJson(this);
    if (_guildScheduledEventIdPresent) {
      json.putIfAbsent(
        'guild_scheduled_event_id',
        () => guildScheduledEventIdValue,
      );
    }
    return json;
  }
}
