// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'saved_message_item_response_message.dart';
import 'saved_message_item_response_origin.dart';
import 'saved_message_item_response_snapshot_snapshot.dart';
import 'saved_message_item_response_snapshot_source_snapshot_source.dart';
import 'saved_message_item_response_source.dart';
import 'snowflake_string_type.dart';

part 'saved_message_item_response.g.dart';

@JsonSerializable()
class SavedMessageItemResponse {
  const SavedMessageItemResponse({
    required this.id,
    required this.kind,
    required this.name,
    required this.tags,
    required this.savedAt,
    required this.snapshotAt,
    required this.snapshot,
    required this.snapshotSource,
    required this.source,
    required this.available,
    required this.message,
    required this.origin,
    this.editedSinceSaved,
    this.contentHidden,
  });

  factory SavedMessageItemResponse.fromJson(Map<String, Object?> json) =>
      _$SavedMessageItemResponseFromJson(json);

  /// Bookmark ID
  @JsonKey(defaultValue: '')
  final SnowflakeStringType id;
  @JsonKey(defaultValue: '')
  final String kind;

  /// Label the person gave the bookmark
  @JsonKey(includeIfNull: true)
  final String? name;
  @JsonKey(defaultValue: <String>[])
  final List<String> tags;
  @JsonKey(name: 'saved_at', defaultValue: _$missingDateTime)
  final DateTime savedAt;

  /// When the copy of the message was taken
  @JsonKey(includeIfNull: true, name: 'snapshot_at')
  final DateTime? snapshotAt;

  /// none for bookmarks brought over from before copies were kept, whose message could no longer be read
  @JsonKey(defaultValue: SavedMessageItemResponseSnapshotSnapshot.$unknown)
  final SavedMessageItemResponseSnapshotSnapshot snapshot;

  /// backfill when the copy was taken later than the save
  @JsonKey(includeIfNull: true, name: 'snapshot_source')
  final SavedMessageItemResponseSnapshotSourceSnapshotSource? snapshotSource;
  @JsonKey(defaultValue: _$missingSavedMessageItemResponseSource)
  final SavedMessageItemResponseSource source;

  /// Whether the viewer can open the message now. A closed DM still counts. Never says why when it cannot
  @JsonKey(defaultValue: false)
  final bool available;

  /// Present when available, true when the message was edited after the save
  @JsonKey(includeIfNull: false, name: 'edited_since_saved')
  final bool? editedSinceSaved;

  /// True when the viewer cannot see 18+ content
  @JsonKey(includeIfNull: false, name: 'content_hidden')
  final bool? contentHidden;

  /// The message as it was when saved. Null when there is no copy
  @JsonKey(includeIfNull: true)
  final SavedMessageItemResponseMessage? message;
  @JsonKey(defaultValue: _$missingSavedMessageItemResponseOrigin)
  final SavedMessageItemResponseOrigin origin;

  Map<String, Object?> toJson() => _$SavedMessageItemResponseToJson(this);
}

DateTime _$missingDateTime() =>
    DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);

SavedMessageItemResponseOrigin _$missingSavedMessageItemResponseOrigin() =>
    SavedMessageItemResponseOrigin.fromJson(const <String, dynamic>{});

SavedMessageItemResponseSource _$missingSavedMessageItemResponseSource() =>
    SavedMessageItemResponseSource.fromJson(const <String, dynamic>{});
