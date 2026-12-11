// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

/// Send with favorite_item_id, or put the link in the message
@JsonEnum()
enum FavoriteItemResponseSendAsSendAs {
  @JsonValue('attachment')
  attachment('attachment'),
  @JsonValue('link')
  link('link'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const FavoriteItemResponseSendAsSendAs(this.json);

  factory FavoriteItemResponseSendAsSendAs.fromJson(String json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;

  String toJson() => json ?? 'null';

  @override
  String toString() => json ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<FavoriteItemResponseSendAsSendAs> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
