// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

/// Reply mention preference bitfield. PREFER_MENTION (1) or PREFER_NO_MENTION (2) sets the default, and NO_WARNING (4) on top of either turns off the warning
@JsonEnum()
enum MentionReplyPreferencesInput {
  @JsonValue(0)
  noPreference(0),
  @JsonValue(1)
  preferMention(1),
  @JsonValue(2)
  preferNoMention(2),
  @JsonValue(5)
  preferMentionNoWarning(5),
  @JsonValue(6)
  preferNoMentionNoWarning(6),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const MentionReplyPreferencesInput(this.json);

  factory MentionReplyPreferencesInput.fromJson(int json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final int? json;

  int? toJson() => json;

  @override
  String toString() => json?.toString() ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<MentionReplyPreferencesInput> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
