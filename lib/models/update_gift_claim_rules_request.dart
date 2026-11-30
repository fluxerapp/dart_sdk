// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'json_nullable.dart';

import 'snowflake_type.dart';

part 'update_gift_claim_rules_request.g.dart';

@JsonSerializable(constructor: '_')
class UpdateGiftClaimRulesRequest {
  UpdateGiftClaimRulesRequest({
    JsonNullable<SnowflakeType> recipientUserId =
        const JsonNullable<SnowflakeType>.undefined(),
    JsonNullable<SnowflakeType> guildId =
        const JsonNullable<SnowflakeType>.undefined(),
    JsonNullable<bool> nonPremiumOnly = const JsonNullable<bool>.undefined(),
  }) : recipientUserId = recipientUserId,
       recipientUserIdValue = recipientUserId.value,
       _recipientUserIdPresent = recipientUserId.isPresent,
       guildId = guildId,
       guildIdValue = guildId.value,
       _guildIdPresent = guildId.isPresent,
       nonPremiumOnly = nonPremiumOnly,
       nonPremiumOnlyValue = nonPremiumOnly.value,
       _nonPremiumOnlyPresent = nonPremiumOnly.isPresent;

  const UpdateGiftClaimRulesRequest._({
    this.recipientUserIdValue,
    this.guildIdValue,
    this.nonPremiumOnlyValue,
  }) : recipientUserId = const JsonNullable<SnowflakeType>.undefined(),
       _recipientUserIdPresent = false,
       guildId = const JsonNullable<SnowflakeType>.undefined(),
       _guildIdPresent = false,
       nonPremiumOnly = const JsonNullable<bool>.undefined(),
       _nonPremiumOnlyPresent = false;
  factory UpdateGiftClaimRulesRequest.patch(Map<String, Object?> json) =>
      UpdateGiftClaimRulesRequest.fromJson(json);

  factory UpdateGiftClaimRulesRequest.fromJson(Map<String, Object?> json) {
    final value = _$UpdateGiftClaimRulesRequestFromJson(json);
    return UpdateGiftClaimRulesRequest(
      recipientUserId: json.containsKey('recipient_user_id')
          ? JsonNullable<SnowflakeType>.of(value.recipientUserIdValue)
          : const JsonNullable<SnowflakeType>.undefined(),
      guildId: json.containsKey('guild_id')
          ? JsonNullable<SnowflakeType>.of(value.guildIdValue)
          : const JsonNullable<SnowflakeType>.undefined(),
      nonPremiumOnly: json.containsKey('non_premium_only')
          ? JsonNullable<bool>.of(value.nonPremiumOnlyValue)
          : const JsonNullable<bool>.undefined(),
    );
  }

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

  Map<String, Object?> toJson() {
    final json = _$UpdateGiftClaimRulesRequestToJson(this);
    if (_recipientUserIdPresent) {
      json.putIfAbsent('recipient_user_id', () => recipientUserIdValue);
    }
    if (_guildIdPresent) {
      json.putIfAbsent('guild_id', () => guildIdValue);
    }
    if (_nonPremiumOnlyPresent) {
      json.putIfAbsent('non_premium_only', () => nonPremiumOnlyValue);
    }
    return json;
  }
}
