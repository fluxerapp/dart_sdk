// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_string_type.dart';
import 'stage_instance_privacy_level_schema.dart';

part 'stage_instance_response.g.dart';

@JsonSerializable()
class StageInstanceResponse {
  const StageInstanceResponse({
    required this.id,
    required this.guildId,
    required this.channelId,
    required this.topic,
    required this.privacyLevel,
    required this.discoverableDisabled,
    required this.guildScheduledEventId,
  });

  factory StageInstanceResponse.fromJson(Map<String, Object?> json) =>
      _$StageInstanceResponseFromJson(json);

  /// The ID of the stage instance
  @JsonKey(defaultValue: '')
  final SnowflakeStringType id;

  /// The ID of the guild the stage belongs to
  @JsonKey(name: 'guild_id', defaultValue: '')
  final SnowflakeStringType guildId;

  /// The ID of the stage channel
  @JsonKey(name: 'channel_id', defaultValue: '')
  final SnowflakeStringType channelId;

  /// The topic of the stage (1-120 characters)
  @JsonKey(defaultValue: '')
  final String topic;
  @JsonKey(
    name: 'privacy_level',
    defaultValue: StageInstancePrivacyLevelSchema.$unknown,
  )
  final StageInstancePrivacyLevelSchema privacyLevel;

  /// Deprecated. Always true
  @JsonKey(name: 'discoverable_disabled', defaultValue: false)
  final bool discoverableDisabled;

  /// The ID of the scheduled event for this stage. Always null
  @JsonKey(includeIfNull: true, name: 'guild_scheduled_event_id')
  final SnowflakeStringType? guildScheduledEventId;

  Map<String, Object?> toJson() => _$StageInstanceResponseToJson(this);
}
