// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'voice_dave_public_key_upload_request.g.dart';

@JsonSerializable()
class VoiceDavePublicKeyUploadRequest {
  const VoiceDavePublicKeyUploadRequest({
    required this.keyVersion,
    required this.publicKey,
    required this.signature,
  });

  factory VoiceDavePublicKeyUploadRequest.fromJson(Map<String, Object?> json) =>
      _$VoiceDavePublicKeyUploadRequestFromJson(json);

  /// The DAVE identity key version, always 2
  @JsonKey(name: 'key_version', defaultValue: 0)
  final num keyVersion;

  /// The composite ML-DSA-65 + P-256 public key (the 1952-byte ML-DSA-65 key followed by the 65-byte uncompressed P-256 point) as data:application/octet-stream;base64 data
  @JsonKey(name: 'public_key', defaultValue: '')
  final String publicKey;

  /// The composite ML-DSA-65 + ECDSA P-256 self-signature over the static client session id and the key, as data:application/octet-stream;base64 data
  @JsonKey(defaultValue: '')
  final String signature;

  Map<String, Object?> toJson() =>
      _$VoiceDavePublicKeyUploadRequestToJson(this);
}
