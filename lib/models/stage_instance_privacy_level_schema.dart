// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

/// Who can see the stage
@JsonEnum()
enum StageInstancePrivacyLevelSchema {
  @JsonValue(1)
  public(1),
  @JsonValue(2)
  guildOnly(2),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const StageInstancePrivacyLevelSchema(this.json);

  factory StageInstancePrivacyLevelSchema.fromJson(int json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final int? json;

  int? toJson() => json;

  @override
  String toString() => json?.toString() ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<StageInstancePrivacyLevelSchema> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
