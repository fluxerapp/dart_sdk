// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_dave_public_key_match_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoiceDavePublicKeyMatchResponse _$VoiceDavePublicKeyMatchResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('VoiceDavePublicKeyMatchResponse', json, ($checkedConvert) {
  final val = VoiceDavePublicKeyMatchResponse(
    isMatch: $checkedConvert('is_match', (v) => v as bool? ?? false),
  );
  return val;
}, fieldKeyMap: const {'isMatch': 'is_match'});

Map<String, dynamic> _$VoiceDavePublicKeyMatchResponseToJson(
  VoiceDavePublicKeyMatchResponse instance,
) => <String, dynamic>{'is_match': instance.isMatch};
