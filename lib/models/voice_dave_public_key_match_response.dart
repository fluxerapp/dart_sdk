// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'voice_dave_public_key_match_response.g.dart';

@JsonSerializable()
class VoiceDavePublicKeyMatchResponse {
  const VoiceDavePublicKeyMatchResponse({required this.isMatch});

  factory VoiceDavePublicKeyMatchResponse.fromJson(Map<String, Object?> json) =>
      _$VoiceDavePublicKeyMatchResponseFromJson(json);

  /// Whether the user currently has this public key published
  @JsonKey(name: 'is_match', defaultValue: false)
  final bool isMatch;

  Map<String, Object?> toJson() =>
      _$VoiceDavePublicKeyMatchResponseToJson(this);
}
