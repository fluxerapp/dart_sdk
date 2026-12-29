import 'package:fluxer_dart/gateway_client/event_parser.dart';
import 'package:fluxer_dart/gateway_client/gateway_event.dart';
import 'package:fluxer_dart/gateway_client/gateway_types.dart';
import 'package:test/test.dart';

const Map<String, Object?> _sound = <String, Object?>{
  'sound_id': '9',
  'name': 'Airhorn',
  'volume': 0.5,
  'emoji_id': null,
  'emoji_name': 'x',
};

void main() {
  const EventParser parser = EventParser();

  test('a guild carries its soundboard', () {
    final GuildCreateData guild = GuildCreateData.fromJson(<String, dynamic>{
      'id': '1',
      'soundboard': true,
      'soundboard_sounds': <Object?>[
        _sound,
        <String, Object?>{..._sound, 'sound_id': '10', 'available': false},
        'broken',
      ],
    });
    expect(guild.soundboard, isTrue);
    expect(
      guild.soundboardSounds.map((sound) => (sound.soundId, sound.available)),
      <Object>[('9', true), ('10', false)],
    );
    final GuildCreateData plain = GuildCreateData.fromJson(<String, dynamic>{
      'id': '1',
    });
    expect(plain.soundboard, isNull);
    expect(plain.soundboardSounds, isEmpty);
  });

  for (final String type in <String>['CREATE', 'UPDATE']) {
    test('GUILD_SOUNDBOARD_SOUND_$type carries one sound', () {
      final GatewayEvent event = parser.parse(
        'GUILD_SOUNDBOARD_SOUND_$type',
        <String, dynamic>{..._sound, 'guild_id': '1'},
      );
      expect(event, isA<GuildSoundboardSoundUpsertEvent>());
      event as GuildSoundboardSoundUpsertEvent;
      expect(event.guildId, '1');
      expect(event.sounds.single.name, 'Airhorn');
      expect(event.enablesSoundboard, isFalse);
    });
  }

  test('lists, bulk updates and deletes keep their guild', () {
    final Map<String, dynamic> many = <String, dynamic>{
      'guild_id': '1',
      'soundboard_sounds': <Object?>[_sound],
    };
    final GatewayEvent update = parser.parse(
      'GUILD_SOUNDBOARD_SOUNDS_UPDATE',
      many,
    );
    expect((update as GuildSoundboardSoundUpsertEvent).enablesSoundboard, true);
    final GatewayEvent list = parser.parse('SOUNDBOARD_SOUNDS', many);
    expect((list as SoundboardSoundsEvent).sounds.single.soundId, '9');
    final GatewayEvent delete = parser.parse(
      'GUILD_SOUNDBOARD_SOUND_DELETE',
      <String, dynamic>{'guild_id': '1', 'sound_id': '9'},
    );
    expect((delete as GuildSoundboardSoundDeleteEvent).soundId, '9');
  });

  test('a sound effect in a channel', () {
    final GatewayEvent event = parser.parse(
      'VOICE_CHANNEL_EFFECT_SEND',
      <String, dynamic>{
        'channel_id': '5',
        'user_id': '7',
        'sound_id': 9,
        'sound_volume': 1,
        'emoji': <String, Object?>{'id': null, 'name': 'x', 'animated': false},
      },
    );
    event as VoiceChannelEffectSendEvent;
    expect(event.soundId, '9');
    expect(event.soundVolume, 1.0);
    expect(event.emoji?.name, 'x');
    expect(event.animationType, isNull);
  });
}
