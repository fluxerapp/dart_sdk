// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'json_nullable.dart';

import 'gift_link_expires_in_schema.dart';

part 'create_gift_link_request.g.dart';

@JsonSerializable(constructor: '_')
class CreateGiftLinkRequest {
  CreateGiftLinkRequest({
    JsonNullable<GiftLinkExpiresInSchema> expiresIn =
        const JsonNullable<GiftLinkExpiresInSchema>.undefined(),
  }) : expiresIn = expiresIn,
       expiresInValue = expiresIn.value,
       _expiresInPresent = expiresIn.isPresent;

  const CreateGiftLinkRequest._({this.expiresInValue})
    : expiresIn = const JsonNullable<GiftLinkExpiresInSchema>.undefined(),
      _expiresInPresent = false;
  factory CreateGiftLinkRequest.patch(Map<String, Object?> json) =>
      CreateGiftLinkRequest.fromJson(json);

  factory CreateGiftLinkRequest.fromJson(Map<String, Object?> json) {
    final value = _$CreateGiftLinkRequestFromJson(json);
    return CreateGiftLinkRequest(
      expiresIn: json.containsKey('expires_in')
          ? JsonNullable<GiftLinkExpiresInSchema>.of(value.expiresInValue)
          : const JsonNullable<GiftLinkExpiresInSchema>.undefined(),
    );
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<GiftLinkExpiresInSchema> expiresIn;
  @JsonKey(includeIfNull: false, name: 'expires_in')
  final GiftLinkExpiresInSchema? expiresInValue;
  final bool _expiresInPresent;

  Map<String, Object?> toJson() {
    final json = _$CreateGiftLinkRequestToJson(this);
    if (_expiresInPresent) {
      json.putIfAbsent('expires_in', () => expiresInValue);
    }
    return json;
  }
}
