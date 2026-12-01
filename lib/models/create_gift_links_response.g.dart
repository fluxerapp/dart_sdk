// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_gift_links_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateGiftLinksResponse _$CreateGiftLinksResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CreateGiftLinksResponse', json, ($checkedConvert) {
  final val = CreateGiftLinksResponse(
    requested: $checkedConvert('requested', (v) => (v as num?)?.toInt() ?? 0),
    gifts: $checkedConvert(
      'gifts',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) => GiftCodeMetadataResponse.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          [],
    ),
  );
  return val;
});

Map<String, dynamic> _$CreateGiftLinksResponseToJson(
  CreateGiftLinksResponse instance,
) => <String, dynamic>{
  'requested': instance.requested,
  'gifts': instance.gifts,
};
