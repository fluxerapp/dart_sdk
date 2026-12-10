// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'domain_migration_discovery_response_moved_web_origins.g.dart';

@JsonSerializable()
class DomainMigrationDiscoveryResponseMovedWebOrigins {
  const DomainMigrationDiscoveryResponseMovedWebOrigins({
    required this.source,
    required this.target,
  });

  factory DomainMigrationDiscoveryResponseMovedWebOrigins.fromJson(
    Map<String, Object?> json,
  ) => _$DomainMigrationDiscoveryResponseMovedWebOriginsFromJson(json);

  /// An old web app origin
  @JsonKey(defaultValue: '')
  final String source;

  /// The new web app origin that replaces it
  @JsonKey(defaultValue: '')
  final String target;

  Map<String, Object?> toJson() =>
      _$DomainMigrationDiscoveryResponseMovedWebOriginsToJson(this);
}
