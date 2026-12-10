// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_string_type.dart';

part 'operator_pass_labs_response.g.dart';

@JsonSerializable()
class OperatorPassLabsResponse {
  const OperatorPassLabsResponse({
    required this.greeting,
    required this.showOperators,
    required this.greeted,
    required this.left,
    required this.member,
    required this.guildId,
    required this.operatorsChannelId,
  });

  factory OperatorPassLabsResponse.fromJson(Map<String, Object?> json) =>
      _$OperatorPassLabsResponseFromJson(json);

  @JsonKey(defaultValue: false)
  final bool greeting;
  @JsonKey(name: 'show_operators', defaultValue: false)
  final bool showOperators;
  @JsonKey(defaultValue: false)
  final bool greeted;
  @JsonKey(defaultValue: false)
  final bool left;
  @JsonKey(defaultValue: false)
  final bool member;
  @JsonKey(includeIfNull: true, name: 'guild_id')
  final SnowflakeStringType? guildId;
  @JsonKey(includeIfNull: true, name: 'operators_channel_id')
  final SnowflakeStringType? operatorsChannelId;

  Map<String, Object?> toJson() => _$OperatorPassLabsResponseToJson(this);
}
