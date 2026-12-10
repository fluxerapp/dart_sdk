// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'json_nullable.dart';

import 'gift_code_duration_type_schema.dart';
import 'gift_link_expires_in_schema.dart';
import 'snowflake_type.dart';

part 'create_gift_links_request.g.dart';

@JsonSerializable(constructor: '_')
class CreateGiftLinksRequest {
  CreateGiftLinksRequest({
    this.durationType,
    this.durationQuantity,
    this.codes,
    this.count,
    this.idempotencyKey,
    JsonNullable<SnowflakeType> recipientUserId =
        const JsonNullable<SnowflakeType>.undefined(),
    JsonNullable<SnowflakeType> guildId =
        const JsonNullable<SnowflakeType>.undefined(),
    JsonNullable<bool> nonPremiumOnly = const JsonNullable<bool>.undefined(),
    JsonNullable<GiftLinkExpiresInSchema> expiresIn =
        const JsonNullable<GiftLinkExpiresInSchema>.undefined(),
  }) : recipientUserId = recipientUserId,
       recipientUserIdValue = recipientUserId.value,
       _recipientUserIdPresent = recipientUserId.isPresent,
       guildId = guildId,
       guildIdValue = guildId.value,
       _guildIdPresent = guildId.isPresent,
       nonPremiumOnly = nonPremiumOnly,
       nonPremiumOnlyValue = nonPremiumOnly.value,
       _nonPremiumOnlyPresent = nonPremiumOnly.isPresent,
       expiresIn = expiresIn,
       expiresInValue = expiresIn.value,
       _expiresInPresent = expiresIn.isPresent;

  const CreateGiftLinksRequest._({
    this.durationType,
    this.durationQuantity,
    this.codes,
    this.count,
    this.recipientUserIdValue,
    this.guildIdValue,
    this.nonPremiumOnlyValue,
    this.expiresInValue,
    this.idempotencyKey,
  }) : recipientUserId = const JsonNullable<SnowflakeType>.undefined(),
       _recipientUserIdPresent = false,
       guildId = const JsonNullable<SnowflakeType>.undefined(),
       _guildIdPresent = false,
       nonPremiumOnly = const JsonNullable<bool>.undefined(),
       _nonPremiumOnlyPresent = false,
       expiresIn = const JsonNullable<GiftLinkExpiresInSchema>.undefined(),
       _expiresInPresent = false;
  factory CreateGiftLinksRequest.patch(Map<String, Object?> json) =>
      CreateGiftLinksRequest.fromJson(json);

  factory CreateGiftLinksRequest.fromJson(Map<String, Object?> json) {
    final value = _$CreateGiftLinksRequestFromJson(json);
    return CreateGiftLinksRequest(
      durationType: value.durationType,
      durationQuantity: value.durationQuantity,
      codes: value.codes,
      count: value.count,
      recipientUserId: json.containsKey('recipient_user_id')
          ? JsonNullable<SnowflakeType>.of(value.recipientUserIdValue)
          : const JsonNullable<SnowflakeType>.undefined(),
      guildId: json.containsKey('guild_id')
          ? JsonNullable<SnowflakeType>.of(value.guildIdValue)
          : const JsonNullable<SnowflakeType>.undefined(),
      nonPremiumOnly: json.containsKey('non_premium_only')
          ? JsonNullable<bool>.of(value.nonPremiumOnlyValue)
          : const JsonNullable<bool>.undefined(),
      expiresIn: json.containsKey('expires_in')
          ? JsonNullable<GiftLinkExpiresInSchema>.of(value.expiresInValue)
          : const JsonNullable<GiftLinkExpiresInSchema>.undefined(),
      idempotencyKey: value.idempotencyKey,
    );
  }

  /// The duration unit of the gifts to send. Send it with duration_quantity and count, or send codes.
  @JsonKey(includeIfNull: false, name: 'duration_type')
  final GiftCodeDurationTypeSchema? durationType;

  /// The duration quantity of the gifts to send, where 0 is lifetime
  @JsonKey(includeIfNull: false, name: 'duration_quantity')
  final int? durationQuantity;

  /// The IDs of the gifts to send, from 1 to 99. Gifts that are not ready to send are left out.
  @JsonKey(includeIfNull: false)
  final List<String>? codes;

  /// How many links to make, from 1 to 99. Required with a gift length. With codes it defaults to the number of codes.
  @JsonKey(includeIfNull: false)
  final int? count;

  /// A key you choose for this request. A retry with the same key within 24 hours returns the same gifts and makes no new links.
  @JsonKey(includeIfNull: false, name: 'idempotency_key')
  final String? idempotencyKey;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<SnowflakeType> recipientUserId;
  @JsonKey(includeIfNull: false, name: 'recipient_user_id')
  final SnowflakeType? recipientUserIdValue;
  final bool _recipientUserIdPresent;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<SnowflakeType> guildId;
  @JsonKey(includeIfNull: false, name: 'guild_id')
  final SnowflakeType? guildIdValue;
  final bool _guildIdPresent;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<bool> nonPremiumOnly;
  @JsonKey(includeIfNull: false, name: 'non_premium_only')
  final bool? nonPremiumOnlyValue;
  final bool _nonPremiumOnlyPresent;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<GiftLinkExpiresInSchema> expiresIn;
  @JsonKey(includeIfNull: false, name: 'expires_in')
  final GiftLinkExpiresInSchema? expiresInValue;
  final bool _expiresInPresent;

  Map<String, Object?> toJson() {
    final json = _$CreateGiftLinksRequestToJson(this);
    if (_recipientUserIdPresent) {
      json.putIfAbsent('recipient_user_id', () => recipientUserIdValue);
    }
    if (_guildIdPresent) {
      json.putIfAbsent('guild_id', () => guildIdValue);
    }
    if (_nonPremiumOnlyPresent) {
      json.putIfAbsent('non_premium_only', () => nonPremiumOnlyValue);
    }
    if (_expiresInPresent) {
      json.putIfAbsent('expires_in', () => expiresInValue);
    }
    return json;
  }
}
