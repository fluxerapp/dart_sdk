// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'account_identity_lock_reason_schema.dart';
import 'instance_setup_schema_install_method_install_method.dart';

part 'instance_setup_schema.g.dart';

/// Initial setup state for self-hosted instances
@JsonSerializable()
class InstanceSetupSchema {
  const InstanceSetupSchema({
    required this.configured,
    required this.adminUrl,
    this.accountIdentityLocked,
    this.accountIdentityLockReason,
    this.setupTokenRequired,
    this.installMethod,
    this.setupCommand,
  });

  factory InstanceSetupSchema.fromJson(Map<String, Object?> json) =>
      _$InstanceSetupSchemaFromJson(json);

  /// Whether the instance administrator has completed initial setup
  @JsonKey(defaultValue: false)
  final bool configured;

  /// Admin panel URL to continue instance setup
  @JsonKey(includeIfNull: true, name: 'admin_url')
  final String? adminUrl;

  /// Present only while a self-hosted instance is unconfigured. True when the sign-in method can no longer change
  @JsonKey(includeIfNull: false, name: 'account_identity_locked')
  final bool? accountIdentityLocked;

  /// Present only while a self-hosted instance is unconfigured. Why the sign-in method can no longer change, or null while it still can
  @JsonKey(includeIfNull: false, name: 'account_identity_lock_reason')
  final AccountIdentityLockReasonSchema? accountIdentityLockReason;

  /// Present only while a self-hosted instance is unconfigured. True when registration needs the setup token
  @JsonKey(includeIfNull: false, name: 'setup_token_required')
  final bool? setupTokenRequired;

  /// Present only while a self-hosted instance is unconfigured. How Fluxer was installed, or null when it is unknown
  @JsonKey(includeIfNull: false, name: 'install_method')
  final InstanceSetupSchemaInstallMethodInstallMethod? installMethod;

  /// Present only while a self-hosted instance is unconfigured. The terminal command that prints the setup token on this install, or null when it is unknown
  @JsonKey(includeIfNull: false, name: 'setup_command')
  final String? setupCommand;

  Map<String, Object?> toJson() => _$InstanceSetupSchemaToJson(this);
}
