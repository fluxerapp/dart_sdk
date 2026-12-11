// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'favorites_assignment_response.g.dart';

@JsonSerializable()
class FavoritesAssignmentResponse {
  const FavoritesAssignmentResponse({
    required this.enabled,
    this.experimentEnabled = false,
  });

  factory FavoritesAssignmentResponse.fromJson(Map<String, Object?> json) =>
      _$FavoritesAssignmentResponseFromJson(json);

  /// Whether the client shows Favorites in place of Saved Media and favourite GIFs
  @JsonKey(defaultValue: false)
  final bool enabled;

  /// Whether Favorites is on for the instance. While false, every client shows Saved Media
  @JsonKey(name: 'experiment_enabled')
  final bool experimentEnabled;

  Map<String, Object?> toJson() => _$FavoritesAssignmentResponseToJson(this);
}
