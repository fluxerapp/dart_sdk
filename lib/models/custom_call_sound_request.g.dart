// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'custom_call_sound_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomCallSoundRequest _$CustomCallSoundRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'CustomCallSoundRequest',
  json,
  ($checkedConvert) {
    final val = CustomCallSoundRequest._(
      animationTypeValue: $checkedConvert(
        'animation_type',
        (v) => v == null
            ? null
            : CustomCallSoundRequestAnimationTypeAnimationType.fromJson(
                (v as num).toInt(),
              ),
      ),
      animationIdValue: $checkedConvert(
        'animation_id',
        (v) => (v as num?)?.toInt(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'animationTypeValue': 'animation_type',
    'animationIdValue': 'animation_id',
  },
);

Map<String, dynamic> _$CustomCallSoundRequestToJson(
  CustomCallSoundRequest instance,
) => <String, dynamic>{
  'animation_type': ?instance.animationTypeValue,
  'animation_id': ?instance.animationIdValue,
};
