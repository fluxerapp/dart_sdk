// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'voice_direct_turn.g.dart';

/// Relay server for direct calls between apps, separate from turn_servers. Apps never get it, only credentials the voice server mints for one attempt
@JsonSerializable()
class VoiceDirectTurn {
  const VoiceDirectTurn({
    required this.urls,
    required this.secret,
    this.stunUrls,
  });

  factory VoiceDirectTurn.fromJson(Map<String, Object?> json) =>
      _$VoiceDirectTurnFromJson(json);

  /// turn: URLs of the relay server with an IP literal and a port, over UDP, IPv4, IPv6 or both
  @JsonKey(defaultValue: <String>[])
  final List<String> urls;

  /// Shared secret the voice server mints per-attempt relay credentials with
  @JsonKey(defaultValue: '')
  final String secret;

  /// stun: URLs with an IP literal and a port
  @JsonKey(includeIfNull: false, name: 'stun_urls')
  final List<String>? stunUrls;

  Map<String, Object?> toJson() => _$VoiceDirectTurnToJson(this);
}
