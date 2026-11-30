// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

/// Seconds until a gift link stops working: 3600, 86400, 604800 or 2592000
@JsonEnum()
enum GiftLinkExpiresInSchema {
  @JsonValue(3600)
  value3600(3600),
  @JsonValue(86400)
  value86400(86400),
  @JsonValue(604800)
  value604800(604800),
  @JsonValue(2592000)
  value2592000(2592000),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const GiftLinkExpiresInSchema(this.json);

  factory GiftLinkExpiresInSchema.fromJson(num json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final num? json;

  num? toJson() => json;

  @override
  String toString() => json?.toString() ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<GiftLinkExpiresInSchema> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
