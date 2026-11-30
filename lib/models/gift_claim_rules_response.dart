// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'gift_claim_guild_response.dart';
import 'user_partial_response.dart';

part 'gift_claim_rules_response.g.dart';

@JsonSerializable()
class GiftClaimRulesResponse {
  const GiftClaimRulesResponse({
    required this.recipient,
    required this.guild,
    required this.nonPremiumOnly,
  });

  factory GiftClaimRulesResponse.fromJson(Map<String, Object?> json) =>
      _$GiftClaimRulesResponseFromJson(json);

  /// The only user who can claim the gift, or null when it is not for one person
  @JsonKey(includeIfNull: true)
  final UserPartialResponse? recipient;

  /// The community whose members can claim the gift, or null when it is not for one community
  @JsonKey(includeIfNull: true)
  final GiftClaimGuildResponse? guild;

  /// Whether people who already have premium are refused
  @JsonKey(name: 'non_premium_only', defaultValue: false)
  final bool nonPremiumOnly;

  Map<String, Object?> toJson() => _$GiftClaimRulesResponseToJson(this);
}
