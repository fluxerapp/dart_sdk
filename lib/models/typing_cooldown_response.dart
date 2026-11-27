// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'int32_type.dart';

part 'typing_cooldown_response.g.dart';

@JsonSerializable()
class TypingCooldownResponse {
  const TypingCooldownResponse({
    this.messageSendCooldownMs,
    this.threadCreateCooldownMs,
  });

  factory TypingCooldownResponse.fromJson(Map<String, Object?> json) =>
      _$TypingCooldownResponseFromJson(json);

  /// Milliseconds until slowmode lets the user send a message
  @JsonKey(includeIfNull: false, name: 'message_send_cooldown_ms')
  final Int32Type? messageSendCooldownMs;

  /// Milliseconds until slowmode lets the user create a thread
  @JsonKey(includeIfNull: false, name: 'thread_create_cooldown_ms')
  final Int32Type? threadCreateCooldownMs;

  Map<String, Object?> toJson() => _$TypingCooldownResponseToJson(this);
}
