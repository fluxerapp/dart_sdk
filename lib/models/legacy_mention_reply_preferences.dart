// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

/// Reply mention preference masked to PREFER_MENTION | PREFER_NO_MENTION (& 3), so the NO_WARNING bit is never set
@JsonEnum()
enum LegacyMentionReplyPreferences {
  @JsonValue(0)
  noPreference(0),
  @JsonValue(1)
  preferMention(1),
  @JsonValue(2)
  preferNoMention(2),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const LegacyMentionReplyPreferences(this.json);

  factory LegacyMentionReplyPreferences.fromJson(int json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final int? json;

  int? toJson() => json;

  @override
  String toString() => json?.toString() ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<LegacyMentionReplyPreferences> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
