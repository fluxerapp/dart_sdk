// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_string_type.dart';

part 'saved_message_item_response_origin_thread_parent.g.dart';

@JsonSerializable()
class SavedMessageItemResponseOriginThreadParent {
  const SavedMessageItemResponseOriginThreadParent({
    required this.id,
    required this.name,
    required this.type,
  });

  factory SavedMessageItemResponseOriginThreadParent.fromJson(
    Map<String, Object?> json,
  ) => _$SavedMessageItemResponseOriginThreadParentFromJson(json);

  @JsonKey(defaultValue: '')
  final SnowflakeStringType id;
  @JsonKey(includeIfNull: true)
  final String? name;
  @JsonKey(defaultValue: 0)
  final int type;

  Map<String, Object?> toJson() =>
      _$SavedMessageItemResponseOriginThreadParentToJson(this);
}
