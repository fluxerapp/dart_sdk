// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'guild_audit_log_entry_response_options.g.dart';

@JsonSerializable()
class GuildAuditLogEntryResponseOptions {
  const GuildAuditLogEntryResponseOptions({
    this.channelId,
    this.count,
    this.deleteMemberDays,
    this.deleteMessageSeconds,
    this.id,
    this.integrationType,
    this.messageId,
    this.membersRemoved,
    this.roleName,
    this.selfAssignable,
    this.type,
    this.inviterId,
    this.maxAge,
    this.maxUses,
    this.temporary,
    this.uses,
  });

  factory GuildAuditLogEntryResponseOptions.fromJson(
    Map<String, Object?> json,
  ) => _$GuildAuditLogEntryResponseOptionsFromJson(json);

  /// Channel ID for relevant actions
  @JsonKey(includeIfNull: false, name: 'channel_id')
  final String? channelId;

  /// Count of items affected
  @JsonKey(includeIfNull: false)
  final num? count;

  /// Deprecated. Whole days of messages deleted, written only by bans recorded before delete_message_seconds
  @JsonKey(includeIfNull: false, name: 'delete_member_days')
  final String? deleteMemberDays;

  /// Seconds of the banned user's messages that the ban deleted, present only when positive
  @JsonKey(includeIfNull: false, name: 'delete_message_seconds')
  final num? deleteMessageSeconds;

  /// ID of the affected entity
  @JsonKey(includeIfNull: false)
  final String? id;

  /// Type of integration
  @JsonKey(includeIfNull: false, name: 'integration_type')
  final num? integrationType;

  /// Message ID for relevant actions
  @JsonKey(includeIfNull: false, name: 'message_id')
  final String? messageId;

  /// Number of members removed
  @JsonKey(includeIfNull: false, name: 'members_removed')
  final num? membersRemoved;

  /// Name of the role when the entry was written
  @JsonKey(includeIfNull: false, name: 'role_name')
  final String? roleName;

  /// Whether the member added or removed the role themselves through self-assignable role sections, present only when true
  @JsonKey(includeIfNull: false, name: 'self_assignable')
  final bool? selfAssignable;

  /// Channel type for CHANNEL_CREATE, CHANNEL_UPDATE and CHANNEL_DELETE. Overwrite target type (0 role, 1 member) for CHANNEL_OVERWRITE_*
  @JsonKey(includeIfNull: false)
  final num? type;

  /// ID of the user who created the invite
  @JsonKey(includeIfNull: false, name: 'inviter_id')
  final String? inviterId;

  /// Maximum age of the invite in seconds
  @JsonKey(includeIfNull: false, name: 'max_age')
  final num? maxAge;

  /// Maximum number of uses for the invite
  @JsonKey(includeIfNull: false, name: 'max_uses')
  final num? maxUses;

  /// Whether the invite grants temporary membership
  @JsonKey(includeIfNull: false)
  final bool? temporary;

  /// Number of times the invite has been used
  @JsonKey(includeIfNull: false)
  final num? uses;

  Map<String, Object?> toJson() =>
      _$GuildAuditLogEntryResponseOptionsToJson(this);
}
