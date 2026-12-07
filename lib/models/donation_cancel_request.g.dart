// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donation_cancel_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DonationCancelRequest _$DonationCancelRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DonationCancelRequest', json, ($checkedConvert) {
  final val = DonationCancelRequest(
    token: $checkedConvert('token', (v) => v as String? ?? ''),
  );
  return val;
});

Map<String, dynamic> _$DonationCancelRequestToJson(
  DonationCancelRequest instance,
) => <String, dynamic>{'token': instance.token};
