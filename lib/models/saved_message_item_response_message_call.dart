// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'saved_message_item_response_message_call.g.dart';

@JsonSerializable()
class SavedMessageItemResponseMessageCall {
  const SavedMessageItemResponseMessageCall({
    required this.participants,
    this.endedTimestamp,
  });

  factory SavedMessageItemResponseMessageCall.fromJson(
    Map<String, Object?> json,
  ) => _$SavedMessageItemResponseMessageCallFromJson(json);

  /// The user IDs of participants in the call
  @JsonKey(defaultValue: <String>[])
  final List<String> participants;

  /// The ISO 8601 timestamp of when the call ended
  @JsonKey(includeIfNull: false, name: 'ended_timestamp')
  final DateTime? endedTimestamp;

  Map<String, Object?> toJson() =>
      _$SavedMessageItemResponseMessageCallToJson(this);
}
