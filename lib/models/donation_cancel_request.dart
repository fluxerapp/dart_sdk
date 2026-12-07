// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'donation_cancel_request.g.dart';

@JsonSerializable()
class DonationCancelRequest {
  const DonationCancelRequest({required this.token});

  factory DonationCancelRequest.fromJson(Map<String, Object?> json) =>
      _$DonationCancelRequestFromJson(json);

  /// Signed cancel link token from a recurring donation receipt
  @JsonKey(defaultValue: '')
  final String token;

  Map<String, Object?> toJson() => _$DonationCancelRequestToJson(this);
}
