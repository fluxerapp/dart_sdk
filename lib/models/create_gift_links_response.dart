// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'gift_code_metadata_response.dart';

part 'create_gift_links_response.g.dart';

@JsonSerializable()
class CreateGiftLinksResponse {
  const CreateGiftLinksResponse({required this.requested, required this.gifts});

  factory CreateGiftLinksResponse.fromJson(Map<String, Object?> json) =>
      _$CreateGiftLinksResponseFromJson(json);

  /// How many links the request asked for
  @JsonKey(defaultValue: 0)
  final int requested;

  /// The gifts that got a link, oldest first. It has fewer than requested when fewer gifts were ready.
  @JsonKey(defaultValue: <GiftCodeMetadataResponse>[])
  final List<GiftCodeMetadataResponse> gifts;

  Map<String, Object?> toJson() => _$CreateGiftLinksResponseToJson(this);
}
