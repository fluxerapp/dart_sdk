// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'token_send_warning_assignment_response.g.dart';

@JsonSerializable()
class TokenSendWarningAssignmentResponse {
  const TokenSendWarningAssignmentResponse({required this.enabled});

  factory TokenSendWarningAssignmentResponse.fromJson(
    Map<String, Object?> json,
  ) => _$TokenSendWarningAssignmentResponseFromJson(json);

  /// Always true. Everyone gets a warning before sending a message with a sign-in token
  @JsonKey(defaultValue: false)
  final bool enabled;

  Map<String, Object?> toJson() =>
      _$TokenSendWarningAssignmentResponseToJson(this);
}
