// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_direct_turn.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoiceDirectTurn _$VoiceDirectTurnFromJson(Map<String, dynamic> json) =>
    $checkedCreate('VoiceDirectTurn', json, ($checkedConvert) {
      final val = VoiceDirectTurn(
        urls: $checkedConvert(
          'urls',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
        ),
        secret: $checkedConvert('secret', (v) => v as String? ?? ''),
        stunUrls: $checkedConvert(
          'stun_urls',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'stunUrls': 'stun_urls'});

Map<String, dynamic> _$VoiceDirectTurnToJson(VoiceDirectTurn instance) =>
    <String, dynamic>{
      'urls': instance.urls,
      'secret': instance.secret,
      'stun_urls': ?instance.stunUrls,
    };
