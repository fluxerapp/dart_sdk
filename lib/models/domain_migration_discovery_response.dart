// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'domain_migration_discovery_response_moved_web_origins.dart';

part 'domain_migration_discovery_response.g.dart';

@JsonSerializable()
class DomainMigrationDiscoveryResponse {
  const DomainMigrationDiscoveryResponse({
    required this.enabled,
    required this.anonymousRolloutBasisPoints,
    required this.rolloutSalt,
    required this.standaloneForwarding,
    required this.movedWebOrigins,
    required this.passkeyMigrationRpId,
    required this.passkeyLegacyRpId,
  });

  factory DomainMigrationDiscoveryResponse.fromJson(
    Map<String, Object?> json,
  ) => _$DomainMigrationDiscoveryResponseFromJson(json);

  /// Whether the domain migration is switched on
  @JsonKey(defaultValue: false)
  final bool enabled;

  /// Share of logged-out devices, in basis points, that move to the new domain
  @JsonKey(name: 'anonymous_rollout_basis_points', defaultValue: 0)
  final int anonymousRolloutBasisPoints;

  /// Salt used to bucket devices and users
  @JsonKey(name: 'rollout_salt', defaultValue: '')
  final String rolloutSalt;

  /// Whether installed desktop web apps forward to the new domain after moving their session
  @JsonKey(name: 'standalone_forwarding', defaultValue: false)
  final bool standaloneForwarding;

  /// Old web app origins and the new origins they moved to, from FLUXER_LEGACY_WEB_ORIGINS
  @JsonKey(
    name: 'moved_web_origins',
    defaultValue: <DomainMigrationDiscoveryResponseMovedWebOrigins>[],
  )
  final List<DomainMigrationDiscoveryResponseMovedWebOrigins> movedWebOrigins;

  /// The passkey relying party ID of the new origins, from FLUXER_PASSKEY_MIGRATION_RP_ID
  @JsonKey(name: 'passkey_migration_rp_id', defaultValue: '')
  final String passkeyMigrationRpId;

  /// The passkey relying party ID of the old origins, from FLUXER_PASSKEY_RP_ID
  @JsonKey(name: 'passkey_legacy_rp_id', defaultValue: '')
  final String passkeyLegacyRpId;

  Map<String, Object?> toJson() =>
      _$DomainMigrationDiscoveryResponseToJson(this);
}
