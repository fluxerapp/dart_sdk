// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'operator_pass_labs_join_response_status_status.dart';
import 'snowflake_string_type.dart';

part 'operator_pass_labs_join_response.g.dart';

@JsonSerializable()
class OperatorPassLabsJoinResponse {
  const OperatorPassLabsJoinResponse({
    required this.status,
    required this.guildId,
    required this.operatorsChannelId,
  });

  factory OperatorPassLabsJoinResponse.fromJson(Map<String, Object?> json) =>
      _$OperatorPassLabsJoinResponseFromJson(json);

  @JsonKey(defaultValue: OperatorPassLabsJoinResponseStatusStatus.$unknown)
  final OperatorPassLabsJoinResponseStatusStatus status;
  @JsonKey(includeIfNull: true, name: 'guild_id')
  final SnowflakeStringType? guildId;
  @JsonKey(includeIfNull: true, name: 'operators_channel_id')
  final SnowflakeStringType? operatorsChannelId;

  Map<String, Object?> toJson() => _$OperatorPassLabsJoinResponseToJson(this);
}
