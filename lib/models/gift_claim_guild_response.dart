// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'snowflake_string_type.dart';

part 'gift_claim_guild_response.g.dart';

@JsonSerializable()
class GiftClaimGuildResponse {
  const GiftClaimGuildResponse({
    required this.id,
    required this.name,
    this.icon,
  });

  factory GiftClaimGuildResponse.fromJson(Map<String, Object?> json) =>
      _$GiftClaimGuildResponseFromJson(json);

  /// The ID of the community
  @JsonKey(defaultValue: '')
  final SnowflakeStringType id;

  /// The name of the community, or null when it no longer exists
  @JsonKey(includeIfNull: true)
  final String? name;

  /// The hash of the community icon
  @JsonKey(includeIfNull: false)
  final String? icon;

  Map<String, Object?> toJson() => _$GiftClaimGuildResponseToJson(this);
}
