// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'operator_pass_visionary_state_schema.dart';
import 'operator_pass_visionary_unavailable_reason_schema.dart';

part 'operator_pass_visionary_response.g.dart';

@JsonSerializable()
class OperatorPassVisionaryResponse {
  const OperatorPassVisionaryResponse({
    required this.state,
    required this.reason,
    required this.since,
    required this.passId,
    required this.certificateNumber,
    required this.certificateUrl,
    required this.labsMember,
    required this.termsVersion,
  });

  factory OperatorPassVisionaryResponse.fromJson(Map<String, Object?> json) =>
      _$OperatorPassVisionaryResponseFromJson(json);

  @JsonKey(defaultValue: OperatorPassVisionaryStateSchema.$unknown)
  final OperatorPassVisionaryStateSchema state;
  @JsonKey(includeIfNull: true)
  final OperatorPassVisionaryUnavailableReasonSchema? reason;
  @JsonKey(defaultValue: _$missingDateTime)
  final DateTime since;
  @JsonKey(includeIfNull: true, name: 'pass_id')
  final String? passId;
  @JsonKey(includeIfNull: true, name: 'certificate_number')
  final int? certificateNumber;
  @JsonKey(includeIfNull: true, name: 'certificate_url')
  final String? certificateUrl;
  @JsonKey(name: 'labs_member', defaultValue: false)
  final bool labsMember;
  @JsonKey(name: 'terms_version', defaultValue: '')
  final String termsVersion;

  Map<String, Object?> toJson() => _$OperatorPassVisionaryResponseToJson(this);
}

DateTime _$missingDateTime() =>
    DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
