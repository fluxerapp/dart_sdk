// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'claim_app_store_transaction_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClaimAppStoreTransactionRequest _$ClaimAppStoreTransactionRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'ClaimAppStoreTransactionRequest',
  json,
  ($checkedConvert) {
    final val = ClaimAppStoreTransactionRequest(
      signedTransaction: $checkedConvert(
        'signed_transaction',
        (v) => v as String? ?? '',
      ),
      giftLinks: $checkedConvert('gift_links', (v) => v as bool?),
    );
    return val;
  },
  fieldKeyMap: const {
    'signedTransaction': 'signed_transaction',
    'giftLinks': 'gift_links',
  },
);

Map<String, dynamic> _$ClaimAppStoreTransactionRequestToJson(
  ClaimAppStoreTransactionRequest instance,
) => <String, dynamic>{
  'signed_transaction': instance.signedTransaction,
  'gift_links': ?instance.giftLinks,
};
