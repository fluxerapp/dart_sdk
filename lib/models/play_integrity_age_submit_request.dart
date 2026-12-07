// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'play_integrity_age_submit_request.g.dart';

@JsonSerializable()
class PlayIntegrityAgeSubmitRequest {
  const PlayIntegrityAgeSubmitRequest({
    required this.packageName,
    required this.integrityToken,
    required this.clientData,
  });

  factory PlayIntegrityAgeSubmitRequest.fromJson(Map<String, Object?> json) =>
      _$PlayIntegrityAgeSubmitRequestFromJson(json);

  @JsonKey(name: 'package_name', defaultValue: '')
  final String packageName;
  @JsonKey(name: 'integrity_token', defaultValue: '')
  final String integrityToken;
  @JsonKey(name: 'client_data', defaultValue: '')
  final String clientData;

  Map<String, Object?> toJson() => _$PlayIntegrityAgeSubmitRequestToJson(this);
}
