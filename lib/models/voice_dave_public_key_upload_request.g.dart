// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_dave_public_key_upload_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoiceDavePublicKeyUploadRequest _$VoiceDavePublicKeyUploadRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('VoiceDavePublicKeyUploadRequest', json, ($checkedConvert) {
  final val = VoiceDavePublicKeyUploadRequest(
    keyVersion: $checkedConvert('key_version', (v) => v as num? ?? 0),
    publicKey: $checkedConvert('public_key', (v) => v as String? ?? ''),
    signature: $checkedConvert('signature', (v) => v as String? ?? ''),
  );
  return val;
}, fieldKeyMap: const {'keyVersion': 'key_version', 'publicKey': 'public_key'});

Map<String, dynamic> _$VoiceDavePublicKeyUploadRequestToJson(
  VoiceDavePublicKeyUploadRequest instance,
) => <String, dynamic>{
  'key_version': instance.keyVersion,
  'public_key': instance.publicKey,
  'signature': instance.signature,
};
