// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'app_attest_key_register_request.g.dart';

@JsonSerializable()
class AppAttestKeyRegisterRequest {
  const AppAttestKeyRegisterRequest({
    required this.keyId,
    required this.attestation,
    required this.challenge,
  });

  factory AppAttestKeyRegisterRequest.fromJson(Map<String, Object?> json) =>
      _$AppAttestKeyRegisterRequestFromJson(json);

  @JsonKey(name: 'key_id', defaultValue: '')
  final String keyId;
  @JsonKey(defaultValue: '')
  final String attestation;
  @JsonKey(defaultValue: '')
  final String challenge;

  Map<String, Object?> toJson() => _$AppAttestKeyRegisterRequestToJson(this);
}
