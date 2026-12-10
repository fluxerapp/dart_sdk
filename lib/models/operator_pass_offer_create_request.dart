// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'discriminator_type.dart';
import 'snowflake_type.dart';
import 'username_type.dart';

part 'operator_pass_offer_create_request.g.dart';

@JsonSerializable()
class OperatorPassOfferCreateRequest {
  const OperatorPassOfferCreateRequest({
    this.recipientId,
    this.username,
    this.discriminator,
    this.confirmLastPass,
  });

  factory OperatorPassOfferCreateRequest.fromJson(Map<String, Object?> json) =>
      _$OperatorPassOfferCreateRequestFromJson(json);

  @JsonKey(includeIfNull: false, name: 'recipient_id')
  final SnowflakeType? recipientId;
  @JsonKey(includeIfNull: false)
  final UsernameType? username;
  @JsonKey(includeIfNull: false)
  final DiscriminatorType? discriminator;
  @JsonKey(includeIfNull: false, name: 'confirm_last_pass')
  final bool? confirmLastPass;

  Map<String, Object?> toJson() => _$OperatorPassOfferCreateRequestToJson(this);
}
