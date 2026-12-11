// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

/// The layout of the poll
@JsonEnum()
enum PollCreateRequestLayoutTypeLayoutType {
  /// The name has been replaced because it contains a keyword. Original name: `DEFAULT`.
  @JsonValue(1)
  valueDefault(1),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const PollCreateRequestLayoutTypeLayoutType(this.json);

  factory PollCreateRequestLayoutTypeLayoutType.fromJson(int json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final int? json;

  int? toJson() => json;

  @override
  String toString() => json?.toString() ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<PollCreateRequestLayoutTypeLayoutType> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
