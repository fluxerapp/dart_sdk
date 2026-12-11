// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'domain_migration_discovery_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DomainMigrationDiscoveryResponse _$DomainMigrationDiscoveryResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'DomainMigrationDiscoveryResponse',
  json,
  ($checkedConvert) {
    final val = DomainMigrationDiscoveryResponse(
      enabled: $checkedConvert('enabled', (v) => v as bool? ?? false),
      anonymousRolloutBasisPoints: $checkedConvert(
        'anonymous_rollout_basis_points',
        (v) => (v as num?)?.toInt() ?? 0,
      ),
      rolloutSalt: $checkedConvert('rollout_salt', (v) => v as String? ?? ''),
      standaloneForwarding: $checkedConvert(
        'standalone_forwarding',
        (v) => v as bool? ?? false,
      ),
      movedWebOrigins: $checkedConvert(
        'moved_web_origins',
        (v) =>
            (v as List<dynamic>?)
                ?.map(
                  (e) =>
                      DomainMigrationDiscoveryResponseMovedWebOrigins.fromJson(
                        e as Map<String, dynamic>,
                      ),
                )
                .toList() ??
            [],
      ),
      passkeyMigrationRpId: $checkedConvert(
        'passkey_migration_rp_id',
        (v) => v as String? ?? '',
      ),
      passkeyLegacyRpId: $checkedConvert(
        'passkey_legacy_rp_id',
        (v) => v as String? ?? '',
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'anonymousRolloutBasisPoints': 'anonymous_rollout_basis_points',
    'rolloutSalt': 'rollout_salt',
    'standaloneForwarding': 'standalone_forwarding',
    'movedWebOrigins': 'moved_web_origins',
    'passkeyMigrationRpId': 'passkey_migration_rp_id',
    'passkeyLegacyRpId': 'passkey_legacy_rp_id',
  },
);

Map<String, dynamic> _$DomainMigrationDiscoveryResponseToJson(
  DomainMigrationDiscoveryResponse instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'anonymous_rollout_basis_points': instance.anonymousRolloutBasisPoints,
  'rollout_salt': instance.rolloutSalt,
  'standalone_forwarding': instance.standaloneForwarding,
  'moved_web_origins': instance.movedWebOrigins,
  'passkey_migration_rp_id': instance.passkeyMigrationRpId,
  'passkey_legacy_rp_id': instance.passkeyLegacyRpId,
};
