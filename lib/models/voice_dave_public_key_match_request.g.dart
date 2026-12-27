// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_dave_public_key_match_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoiceDavePublicKeyMatchRequest _$VoiceDavePublicKeyMatchRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('VoiceDavePublicKeyMatchRequest', json, ($checkedConvert) {
  final val = VoiceDavePublicKeyMatchRequest(
    keyVersion: $checkedConvert('key_version', (v) => v as num? ?? 0),
    publicKey: $checkedConvert('public_key', (v) => v as String? ?? ''),
  );
  return val;
}, fieldKeyMap: const {'keyVersion': 'key_version', 'publicKey': 'public_key'});

Map<String, dynamic> _$VoiceDavePublicKeyMatchRequestToJson(
  VoiceDavePublicKeyMatchRequest instance,
) => <String, dynamic>{
  'key_version': instance.keyVersion,
  'public_key': instance.publicKey,
};
