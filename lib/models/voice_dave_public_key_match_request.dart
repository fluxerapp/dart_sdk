// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'voice_dave_public_key_match_request.g.dart';

@JsonSerializable()
class VoiceDavePublicKeyMatchRequest {
  const VoiceDavePublicKeyMatchRequest({
    required this.keyVersion,
    required this.publicKey,
  });

  factory VoiceDavePublicKeyMatchRequest.fromJson(Map<String, Object?> json) =>
      _$VoiceDavePublicKeyMatchRequestFromJson(json);

  /// The DAVE identity key version, always 2
  @JsonKey(name: 'key_version', defaultValue: 0)
  final num keyVersion;

  /// The composite ML-DSA-65 + P-256 public key (the 1952-byte ML-DSA-65 key followed by the 65-byte uncompressed P-256 point) to check, as data:application/octet-stream;base64 data
  @JsonKey(name: 'public_key', defaultValue: '')
  final String publicKey;

  Map<String, Object?> toJson() => _$VoiceDavePublicKeyMatchRequestToJson(this);
}
