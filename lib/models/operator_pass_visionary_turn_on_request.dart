// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'operator_pass_certificate_name_type.dart';
import 'operator_pass_visionary_turn_on_request_wall_wall.dart';

part 'operator_pass_visionary_turn_on_request.g.dart';

@JsonSerializable()
class OperatorPassVisionaryTurnOnRequest {
  const OperatorPassVisionaryTurnOnRequest({
    required this.certificateName,
    required this.showBadge,
    required this.termsAccepted,
    required this.ageConfirmed,
    required this.termsVersion,
    required this.boxTextVersion,
    this.wall,
    this.labsGreeting,
    this.consentLocale,
  });

  factory OperatorPassVisionaryTurnOnRequest.fromJson(
    Map<String, Object?> json,
  ) => _$OperatorPassVisionaryTurnOnRequestFromJson(json);

  @JsonKey(name: 'certificate_name', defaultValue: '')
  final OperatorPassCertificateNameType certificateName;
  @JsonKey(name: 'show_badge', defaultValue: false)
  final bool showBadge;
  @JsonKey(includeIfNull: false)
  final OperatorPassVisionaryTurnOnRequestWallWall? wall;
  @JsonKey(includeIfNull: false, name: 'labs_greeting')
  final bool? labsGreeting;
  @JsonKey(name: 'terms_accepted', defaultValue: false)
  final bool termsAccepted;
  @JsonKey(name: 'age_confirmed', defaultValue: false)
  final bool ageConfirmed;
  @JsonKey(name: 'terms_version', defaultValue: '')
  final String termsVersion;
  @JsonKey(name: 'box_text_version', defaultValue: '')
  final String boxTextVersion;
  @JsonKey(includeIfNull: false, name: 'consent_locale')
  final String? consentLocale;

  Map<String, Object?> toJson() =>
      _$OperatorPassVisionaryTurnOnRequestToJson(this);
}
