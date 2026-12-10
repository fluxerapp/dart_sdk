// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'operator_pass_listing_status_schema.dart';
import 'operator_pass_wall_display_state_schema.dart';

part 'operator_pass_listing_response.g.dart';

@JsonSerializable()
class OperatorPassListingResponse {
  const OperatorPassListingResponse({
    required this.wallName,
    required this.wallQuote,
    required this.wallOptOut,
    required this.keepAsIs,
    required this.releaseListOptIn,
    required this.status,
    required this.displayState,
    required this.shownName,
    required this.shownAvatarUrl,
    required this.listedAt,
    required this.releaseYear,
    required this.hasWall,
    required this.passCount,
  });

  factory OperatorPassListingResponse.fromJson(Map<String, Object?> json) =>
      _$OperatorPassListingResponseFromJson(json);

  @JsonKey(includeIfNull: true, name: 'wall_name')
  final String? wallName;
  @JsonKey(includeIfNull: true, name: 'wall_quote')
  final String? wallQuote;
  @JsonKey(name: 'wall_opt_out', defaultValue: false)
  final bool wallOptOut;
  @JsonKey(name: 'keep_as_is', defaultValue: false)
  final bool keepAsIs;
  @JsonKey(name: 'release_list_opt_in', defaultValue: false)
  final bool releaseListOptIn;
  @JsonKey(defaultValue: OperatorPassListingStatusSchema.$unknown)
  final OperatorPassListingStatusSchema status;
  @JsonKey(includeIfNull: true, name: 'display_state')
  final OperatorPassWallDisplayStateSchema? displayState;
  @JsonKey(includeIfNull: true, name: 'shown_name')
  final String? shownName;
  @JsonKey(includeIfNull: true, name: 'shown_avatar_url')
  final String? shownAvatarUrl;
  @JsonKey(includeIfNull: true, name: 'listed_at')
  final DateTime? listedAt;
  @JsonKey(includeIfNull: true, name: 'release_year')
  final int? releaseYear;
  @JsonKey(name: 'has_wall', defaultValue: false)
  final bool hasWall;
  @JsonKey(name: 'pass_count', defaultValue: 0)
  final int passCount;

  Map<String, Object?> toJson() => _$OperatorPassListingResponseToJson(this);
}
