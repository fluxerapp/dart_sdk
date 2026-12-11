// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'favorites_mode.dart';
import 'non_negative_safe_integer_type.dart';
import 'snowflake_string_type.dart';

part 'favorites_state_response.g.dart';

@JsonSerializable()
class FavoritesStateResponse {
  const FavoritesStateResponse({
    required this.version,
    required this.mode,
    required this.total,
    required this.ramLimit,
    required this.ready,
  });

  factory FavoritesStateResponse.fromJson(Map<String, Object?> json) =>
      _$FavoritesStateResponseFromJson(json);

  /// Changes whenever the collection changes. Compare for equality only
  @JsonKey(defaultValue: '')
  final SnowflakeStringType version;
  @JsonKey(defaultValue: FavoritesMode.$unknown)
  final FavoritesMode mode;

  /// Number of favorites
  @JsonKey(defaultValue: 0)
  final NonNegativeSafeIntegerType total;

  /// How many items the client should keep in memory
  @JsonKey(name: 'ram_limit', defaultValue: 0)
  final NonNegativeSafeIntegerType ramLimit;

  /// False while older saved items are still being brought in
  @JsonKey(defaultValue: false)
  final bool ready;

  Map<String, Object?> toJson() => _$FavoritesStateResponseToJson(this);
}
