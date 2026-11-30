// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_gift_link_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateGiftLinkRequest _$CreateGiftLinkRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CreateGiftLinkRequest', json, ($checkedConvert) {
  final val = CreateGiftLinkRequest._(
    expiresInValue: $checkedConvert(
      'expires_in',
      (v) => v == null ? null : GiftLinkExpiresInSchema.fromJson(v as num),
    ),
  );
  return val;
}, fieldKeyMap: const {'expiresInValue': 'expires_in'});

Map<String, dynamic> _$CreateGiftLinkRequestToJson(
  CreateGiftLinkRequest instance,
) => <String, dynamic>{'expires_in': ?instance.expiresInValue};
