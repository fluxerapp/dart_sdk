// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'json_nullable.dart';

import 'custom_call_sound_request_animation_type_animation_type.dart';

part 'custom_call_sound_request.g.dart';

@JsonSerializable(constructor: '_')
class CustomCallSoundRequest {
  CustomCallSoundRequest({
    JsonNullable<CustomCallSoundRequestAnimationTypeAnimationType>
        animationType =
        const JsonNullable<
          CustomCallSoundRequestAnimationTypeAnimationType
        >.undefined(),
    JsonNullable<int> animationId = const JsonNullable<int>.undefined(),
  }) : animationType = animationType,
       animationTypeValue = animationType.value,
       _animationTypePresent = animationType.isPresent,
       animationId = animationId,
       animationIdValue = animationId.value,
       _animationIdPresent = animationId.isPresent;

  const CustomCallSoundRequest._({
    this.animationTypeValue,
    this.animationIdValue,
  }) : animationType =
           const JsonNullable<
             CustomCallSoundRequestAnimationTypeAnimationType
           >.undefined(),
       _animationTypePresent = false,
       animationId = const JsonNullable<int>.undefined(),
       _animationIdPresent = false;
  factory CustomCallSoundRequest.patch(Map<String, Object?> json) =>
      CustomCallSoundRequest.fromJson(json);

  factory CustomCallSoundRequest.fromJson(Map<String, Object?> json) {
    final value = _$CustomCallSoundRequestFromJson(json);
    return CustomCallSoundRequest(
      animationType: json.containsKey('animation_type')
          ? JsonNullable<CustomCallSoundRequestAnimationTypeAnimationType>.of(
              value.animationTypeValue,
            )
          : const JsonNullable<
              CustomCallSoundRequestAnimationTypeAnimationType
            >.undefined(),
      animationId: json.containsKey('animation_id')
          ? JsonNullable<int>.of(value.animationIdValue)
          : const JsonNullable<int>.undefined(),
    );
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<CustomCallSoundRequestAnimationTypeAnimationType>
  animationType;
  @JsonKey(includeIfNull: false, name: 'animation_type')
  final CustomCallSoundRequestAnimationTypeAnimationType? animationTypeValue;
  final bool _animationTypePresent;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final JsonNullable<int> animationId;
  @JsonKey(includeIfNull: false, name: 'animation_id')
  final int? animationIdValue;
  final bool _animationIdPresent;

  Map<String, Object?> toJson() {
    final json = _$CustomCallSoundRequestToJson(this);
    if (_animationTypePresent) {
      json.putIfAbsent('animation_type', () => animationTypeValue);
    }
    if (_animationIdPresent) {
      json.putIfAbsent('animation_id', () => animationIdValue);
    }
    return json;
  }
}
