// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

/// When the vote counts of a poll are shown
@JsonEnum()
enum PollResultsVisibilityInput {
  @JsonValue(0)
  always(0),
  @JsonValue(1)
  afterVoting(1),
  @JsonValue(2)
  afterEnd(2),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const PollResultsVisibilityInput(this.json);

  factory PollResultsVisibilityInput.fromJson(int json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final int? json;

  int? toJson() => json;

  @override
  String toString() => json?.toString() ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<PollResultsVisibilityInput> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
