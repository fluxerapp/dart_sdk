// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_string_type.dart';

part 'saved_message_item_response_origin_recipients.g.dart';

@JsonSerializable()
class SavedMessageItemResponseOriginRecipients {
  const SavedMessageItemResponseOriginRecipients({
    required this.id,
    required this.username,
    required this.globalName,
  });

  factory SavedMessageItemResponseOriginRecipients.fromJson(
    Map<String, Object?> json,
  ) => _$SavedMessageItemResponseOriginRecipientsFromJson(json);

  @JsonKey(defaultValue: '')
  final SnowflakeStringType id;
  @JsonKey(defaultValue: '')
  final String username;
  @JsonKey(includeIfNull: true, name: 'global_name')
  final String? globalName;

  Map<String, Object?> toJson() =>
      _$SavedMessageItemResponseOriginRecipientsToJson(this);
}
