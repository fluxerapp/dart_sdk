// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'json_nullable.dart';

import 'cnpj_schema.dart';
import 'operator_pass_certificate_name_type.dart';
import 'operator_pass_wall_name_type.dart';

part 'operator_pass_checkout_request.g.dart';

@JsonSerializable(constructor: '_')
class OperatorPassCheckoutRequest {
  OperatorPassCheckoutRequest({
    this.countryCode,
    this.quote,
    this.deliveryConsent,
    this.certificateNames,
    this.wallOptOut,
    this.labsGreeting,
    this.consentLocale,
    this.ageConfirmed,
    this.isBusiness,
    this.cnpj,
    this.quantity = 1,
    JsonNullable<OperatorPassWallNameType> wallName =
        const JsonNullable<OperatorPassWallNameType>.undefined(),
  }) : wallName = wallName,
       wallNameValue = wallName.value,
       _wallNamePresent = wallName.isPresent;

  const OperatorPassCheckoutRequest._({
    this.countryCode,
    this.quote,
    this.deliveryConsent,
    this.certificateNames,
    this.wallNameValue,
    this.wallOptOut,
    this.labsGreeting,
    this.consentLocale,
    this.ageConfirmed,
    this.isBusiness,
    this.cnpj,
    this.quantity = 1,
  }) : wallName = const JsonNullable<OperatorPassWallNameType>.undefined(),
       _wallNamePresent = false;
  factory OperatorPassCheckoutRequest.patch(Map<String, Object?> json) =>
      OperatorPassCheckoutRequest.fromJson(json);

  factory OperatorPassCheckoutRequest.fromJson(Map<String, Object?> json) {
    final value = _$OperatorPassCheckoutRequestFromJson(json);
    return OperatorPassCheckoutRequest(
      countryCode: value.countryCode,
      quote: value.quote,
      deliveryConsent: value.deliveryConsent,
      certificateNames: value.certificateNames,
      wallName: json.containsKey('wall_name')
          ? JsonNullable<OperatorPassWallNameType>.of(value.wallNameValue)
          : const JsonNullable<OperatorPassWallNameType>.undefined(),
      wallOptOut: value.wallOptOut,
      labsGreeting: value.labsGreeting,
      consentLocale: value.consentLocale,
      ageConfirmed: value.ageConfirmed,
      isBusiness: value.isBusiness,
      cnpj: value.cnpj,
      quantity: value.quantity,
    );
  }

  final int quantity;
  @JsonKey(includeIfNull: false, name: 'country_code')
  final String? countryCode;
  @JsonKey(includeIfNull: false)
  final String? quote;
  @JsonKey(includeIfNull: false, name: 'delivery_consent')
  final bool? deliveryConsent;
  @JsonKey(includeIfNull: false, name: 'certificate_names')
  final List<OperatorPassCertificateNameType>? certificateNames;
  @JsonKey(includeIfNull: false, name: 'wall_opt_out')
  final bool? wallOptOut;
  @JsonKey(includeIfNull: false, name: 'labs_greeting')
  final bool? labsGreeting;
  @JsonKey(includeIfNull: false, name: 'consent_locale')
  final String? consentLocale;
  @JsonKey(includeIfNull: false, name: 'age_confirmed')
  final bool? ageConfirmed;
  @JsonKey(includeIfNull: false, name: 'is_business')
  final bool? isBusiness;
  @JsonKey(includeIfNull: false)
  final CnpjSchema? cnpj;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<OperatorPassWallNameType> wallName;
  @JsonKey(includeIfNull: false, name: 'wall_name')
  final OperatorPassWallNameType? wallNameValue;
  final bool _wallNamePresent;

  Map<String, Object?> toJson() {
    final json = _$OperatorPassCheckoutRequestToJson(this);
    if (_wallNamePresent) {
      json.putIfAbsent('wall_name', () => wallNameValue);
    }
    return json;
  }
}
