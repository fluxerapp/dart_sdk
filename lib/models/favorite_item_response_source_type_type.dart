// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

@JsonEnum()
enum FavoriteItemResponseSourceTypeType {
  @JsonValue('attachment')
  attachment('attachment'),
  @JsonValue('embed')
  embed('embed'),
  @JsonValue('provider')
  provider('provider'),
  @JsonValue('url')
  url('url'),
  @JsonValue('upload')
  upload('upload'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const FavoriteItemResponseSourceTypeType(this.json);

  factory FavoriteItemResponseSourceTypeType.fromJson(String json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;

  String toJson() => json ?? 'null';

  @override
  String toString() => json ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<FavoriteItemResponseSourceTypeType> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
