// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'operator_pass_wall_operator_response.dart';

part 'operator_pass_wall_response.g.dart';

@JsonSerializable()
class OperatorPassWallResponse {
  const OperatorPassWallResponse({
    required this.version,
    required this.operators,
  });

  factory OperatorPassWallResponse.fromJson(Map<String, Object?> json) =>
      _$OperatorPassWallResponseFromJson(json);

  @JsonKey(defaultValue: 0)
  final int version;
  @JsonKey(defaultValue: <OperatorPassWallOperatorResponse>[])
  final List<OperatorPassWallOperatorResponse> operators;

  Map<String, Object?> toJson() => _$OperatorPassWallResponseToJson(this);
}
