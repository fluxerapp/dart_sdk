// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'operator_pass_labs_response.dart';
import 'operator_pass_offer_response.dart';
import 'operator_pass_unit_response.dart';
import 'operator_pass_visionary_response.dart';

part 'operator_pass_passes_response.g.dart';

@JsonSerializable()
class OperatorPassPassesResponse {
  const OperatorPassPassesResponse({
    required this.count,
    required this.passes,
    required this.incomingOffers,
    required this.outgoingOffers,
    required this.labs,
    this.recognitionCount,
    this.passedOn,
    this.visionary,
  });

  factory OperatorPassPassesResponse.fromJson(Map<String, Object?> json) =>
      _$OperatorPassPassesResponseFromJson(json);

  @JsonKey(defaultValue: 0)
  final int count;
  @JsonKey(includeIfNull: false, name: 'recognition_count')
  final int? recognitionCount;
  @JsonKey(defaultValue: <OperatorPassUnitResponse>[])
  final List<OperatorPassUnitResponse> passes;
  @JsonKey(name: 'incoming_offers', defaultValue: <OperatorPassOfferResponse>[])
  final List<OperatorPassOfferResponse> incomingOffers;
  @JsonKey(name: 'outgoing_offers', defaultValue: <OperatorPassOfferResponse>[])
  final List<OperatorPassOfferResponse> outgoingOffers;
  @JsonKey(includeIfNull: false, name: 'passed_on')
  final List<OperatorPassOfferResponse>? passedOn;
  @JsonKey(includeIfNull: false)
  final OperatorPassVisionaryResponse? visionary;
  @JsonKey(defaultValue: _$missingOperatorPassLabsResponse)
  final OperatorPassLabsResponse labs;

  Map<String, Object?> toJson() => _$OperatorPassPassesResponseToJson(this);
}

OperatorPassLabsResponse _$missingOperatorPassLabsResponse() =>
    OperatorPassLabsResponse.fromJson(const <String, dynamic>{});
