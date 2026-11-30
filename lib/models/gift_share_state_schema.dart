// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

/// held has no working link, shared has a link that works, expired has a link past its expiry, and redeemed has been claimed
@JsonEnum()
enum GiftShareStateSchema {
  @JsonValue('held')
  held('held'),
  @JsonValue('shared')
  shared('shared'),
  @JsonValue('expired')
  expired('expired'),
  @JsonValue('redeemed')
  redeemed('redeemed'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const GiftShareStateSchema(this.json);

  factory GiftShareStateSchema.fromJson(String json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;

  String toJson() => json ?? 'null';

  @override
  String toString() => json ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<GiftShareStateSchema> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
