// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stage_instance_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StageInstanceUpdateRequest _$StageInstanceUpdateRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('StageInstanceUpdateRequest', json, ($checkedConvert) {
  final val = StageInstanceUpdateRequest(
    topic: $checkedConvert('topic', (v) => v as String?),
    privacyLevel: $checkedConvert(
      'privacy_level',
      (v) => v == null
          ? null
          : StageInstancePrivacyLevelSchemaInput.fromJson((v as num).toInt()),
    ),
  );
  return val;
}, fieldKeyMap: const {'privacyLevel': 'privacy_level'});

Map<String, dynamic> _$StageInstanceUpdateRequestToJson(
  StageInstanceUpdateRequest instance,
) => <String, dynamic>{
  'topic': ?instance.topic,
  'privacy_level': ?instance.privacyLevel,
};
