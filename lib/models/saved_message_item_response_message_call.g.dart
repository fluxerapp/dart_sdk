// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_message_item_response_message_call.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SavedMessageItemResponseMessageCall
_$SavedMessageItemResponseMessageCallFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SavedMessageItemResponseMessageCall', json, (
      $checkedConvert,
    ) {
      final val = SavedMessageItemResponseMessageCall(
        participants: $checkedConvert(
          'participants',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
        ),
        endedTimestamp: $checkedConvert(
          'ended_timestamp',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    }, fieldKeyMap: const {'endedTimestamp': 'ended_timestamp'});

Map<String, dynamic> _$SavedMessageItemResponseMessageCallToJson(
  SavedMessageItemResponseMessageCall instance,
) => <String, dynamic>{
  'participants': instance.participants,
  'ended_timestamp': ?instance.endedTimestamp?.toIso8601String(),
};
