// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

/// none for bookmarks brought over from before copies were kept, whose message could no longer be read
@JsonEnum()
enum SavedMessageItemResponseSnapshotSnapshot {
  @JsonValue('full')
  full('full'),
  @JsonValue('none')
  none('none'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const SavedMessageItemResponseSnapshotSnapshot(this.json);

  factory SavedMessageItemResponseSnapshotSnapshot.fromJson(String json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;

  String toJson() => json ?? 'null';

  @override
  String toString() => json ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<SavedMessageItemResponseSnapshotSnapshot> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
