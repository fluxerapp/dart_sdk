// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token_send_warning_assignment_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TokenSendWarningAssignmentResponse _$TokenSendWarningAssignmentResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('TokenSendWarningAssignmentResponse', json, (
  $checkedConvert,
) {
  final val = TokenSendWarningAssignmentResponse(
    enabled: $checkedConvert('enabled', (v) => v as bool? ?? false),
  );
  return val;
});

Map<String, dynamic> _$TokenSendWarningAssignmentResponseToJson(
  TokenSendWarningAssignmentResponse instance,
) => <String, dynamic>{'enabled': instance.enabled};
