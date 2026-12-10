// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'domain_migration_discovery_response_moved_web_origins.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DomainMigrationDiscoveryResponseMovedWebOrigins
_$DomainMigrationDiscoveryResponseMovedWebOriginsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DomainMigrationDiscoveryResponseMovedWebOrigins', json, (
  $checkedConvert,
) {
  final val = DomainMigrationDiscoveryResponseMovedWebOrigins(
    source: $checkedConvert('source', (v) => v as String? ?? ''),
    target: $checkedConvert('target', (v) => v as String? ?? ''),
  );
  return val;
});

Map<String, dynamic> _$DomainMigrationDiscoveryResponseMovedWebOriginsToJson(
  DomainMigrationDiscoveryResponseMovedWebOrigins instance,
) => <String, dynamic>{'source': instance.source, 'target': instance.target};
