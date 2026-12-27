// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

@JsonEnum()
enum OperatorPassCurrencySchema {
  @JsonValue('USD')
  usd('USD'),
  @JsonValue('EUR')
  eur('EUR'),
  @JsonValue('AUD')
  aud('AUD'),
  @JsonValue('BRL')
  brl('BRL'),
  @JsonValue('CAD')
  cad('CAD'),
  @JsonValue('DKK')
  dkk('DKK'),
  @JsonValue('GBP')
  gbp('GBP'),
  @JsonValue('INR')
  inr('INR'),
  @JsonValue('ISK')
  isk('ISK'),
  @JsonValue('NOK')
  nok('NOK'),
  @JsonValue('PLN')
  pln('PLN'),
  @JsonValue('SEK')
  sek('SEK'),

  /// The name has been replaced because it contains a keyword. Original name: `TRY`.
  @JsonValue('TRY')
  valueTry('TRY'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const OperatorPassCurrencySchema(this.json);

  factory OperatorPassCurrencySchema.fromJson(String json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;

  String toJson() => json ?? 'null';

  @override
  String toString() => json ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<OperatorPassCurrencySchema> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
