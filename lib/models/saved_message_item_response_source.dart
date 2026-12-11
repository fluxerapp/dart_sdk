// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_string_type.dart';

part 'saved_message_item_response_source.g.dart';

@JsonSerializable()
class SavedMessageItemResponseSource {
  const SavedMessageItemResponseSource({
    required this.type,
    required this.guildId,
    required this.channelId,
    required this.messageId,
  });

  factory SavedMessageItemResponseSource.fromJson(Map<String, Object?> json) =>
      _$SavedMessageItemResponseSourceFromJson(json);

  @JsonKey(defaultValue: '')
  final String type;
  @JsonKey(includeIfNull: true, name: 'guild_id')
  final SnowflakeStringType? guildId;
  @JsonKey(name: 'channel_id', defaultValue: '')
  final SnowflakeStringType channelId;
  @JsonKey(name: 'message_id', defaultValue: '')
  final SnowflakeStringType messageId;

  Map<String, Object?> toJson() => _$SavedMessageItemResponseSourceToJson(this);
}
