// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'operator_pass_wall_operator_response.g.dart';

@JsonSerializable()
class OperatorPassWallOperatorResponse {
  const OperatorPassWallOperatorResponse({
    required this.id,
    required this.name,
    required this.avatar,
    required this.avatarUrl,
    required this.tier,
    this.count,
    this.business,
    this.quote,
  });

  factory OperatorPassWallOperatorResponse.fromJson(
    Map<String, Object?> json,
  ) => _$OperatorPassWallOperatorResponseFromJson(json);

  @JsonKey(defaultValue: '')
  final String id;
  @JsonKey(defaultValue: '')
  final String name;
  @JsonKey(includeIfNull: true)
  final String? avatar;
  @JsonKey(includeIfNull: true, name: 'avatar_url')
  final String? avatarUrl;
  @JsonKey(includeIfNull: false)
  final int? count;
  @JsonKey(defaultValue: 0)
  final int tier;
  @JsonKey(includeIfNull: false)
  final bool? business;
  @JsonKey(includeIfNull: false)
  final String? quote;

  Map<String, Object?> toJson() =>
      _$OperatorPassWallOperatorResponseToJson(this);
}
