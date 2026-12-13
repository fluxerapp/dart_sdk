// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'saved_message_item_response_origin_kind_kind.dart';
import 'saved_message_item_response_origin_guild.dart';
import 'saved_message_item_response_origin_channel.dart';
import 'saved_message_item_response_origin_thread_parent.dart';
import 'user_partial_response.dart';

part 'saved_message_item_response_origin.g.dart';

@JsonSerializable()
class SavedMessageItemResponseOrigin {
  const SavedMessageItemResponseOrigin({
    required this.kind,
    required this.guild,
    required this.channel,
    required this.threadParent,
    required this.recipients,
  });

  factory SavedMessageItemResponseOrigin.fromJson(Map<String, Object?> json) =>
      _$SavedMessageItemResponseOriginFromJson(json);

  @JsonKey(defaultValue: SavedMessageItemResponseOriginKindKind.$unknown)
  final SavedMessageItemResponseOriginKindKind kind;
  @JsonKey(includeIfNull: true)
  final SavedMessageItemResponseOriginGuild? guild;
  @JsonKey(defaultValue: _$missingSavedMessageItemResponseOriginChannel)
  final SavedMessageItemResponseOriginChannel channel;
  @JsonKey(includeIfNull: true, name: 'thread_parent')
  final SavedMessageItemResponseOriginThreadParent? threadParent;

  /// The other people in a DM or group DM as they are now, without the viewer. Null for community channels
  @JsonKey(includeIfNull: true)
  final List<UserPartialResponse>? recipients;

  Map<String, Object?> toJson() => _$SavedMessageItemResponseOriginToJson(this);
}

SavedMessageItemResponseOriginChannel
_$missingSavedMessageItemResponseOriginChannel() =>
    SavedMessageItemResponseOriginChannel.fromJson(const <String, dynamic>{});
