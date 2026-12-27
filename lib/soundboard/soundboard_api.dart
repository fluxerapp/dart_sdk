// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/custom_call_sound_request.dart';
import '../models/guild_expression_source_guild_response.dart';
import '../models/guild_soundboard_sound_create_request.dart';
import '../models/guild_soundboard_sound_list_response.dart';
import '../models/guild_soundboard_sound_update_request.dart';
import '../models/snowflake_type.dart';
import '../models/soundboard_default_sound_list_response.dart';
import '../models/soundboard_sound_response.dart';
import '../models/soundboard_sound_send_request.dart';

part 'soundboard_api.g.dart';

@RestApi()
abstract class SoundboardApi {
  factory SoundboardApi(Dio dio, {String? baseUrl}) = _SoundboardApi;

  /// Send custom call sound.
  ///
  /// Plays your entrance sound (join_sound) in the guild voice channel you are connected to. The guild's settings row is used first, then the null guild row. Needs the entrance sound perk and the same rules as Send soundboard sound. Answers 204 without an event in DM calls or when no entrance sound is set.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/channels/{channel_id}/custom-call-sounds')
  Future<void> sendCustomCallSound({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() CustomCallSoundRequest? body,
  });

  /// Send soundboard sound.
  ///
  /// Plays a soundboard sound in the voice channel you are connected to and sends a Voice Channel Effect Send event to everyone in it, you included. You cannot be server muted, deafened or suppressed, and you need SPEAK and USE_SOUNDBOARD. A sound from another guild also needs USE_EXTERNAL_SOUNDS, premium and membership of that guild.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/channels/{channel_id}/send-soundboard-sound')
  Future<void> sendSoundboardSound({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() required SoundboardSoundSendRequest body,
  });

  /// List guild soundboard sounds.
  ///
  /// Returns the soundboard sounds of the guild. Includes the user field when the caller has CREATE_EXPRESSIONS or MANAGE_EXPRESSIONS.
  ///
  /// [guildId] - The ID of the guild.
  @GET('/guilds/{guild_id}/soundboard-sounds')
  Future<GuildSoundboardSoundListResponse> listGuildSoundboardSounds({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Create guild soundboard sound.
  ///
  /// Creates a soundboard sound in the guild. Requires CREATE_EXPRESSIONS. The sound is an MP3 or OGG file of at most 512 KiB and 5.2 seconds.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/guilds/{guild_id}/soundboard-sounds')
  Future<SoundboardSoundResponse> createGuildSoundboardSound({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() required GuildSoundboardSoundCreateRequest body,
  });

  /// Get guild soundboard sound.
  ///
  /// Returns one soundboard sound of the guild. Includes the user field when the caller has CREATE_EXPRESSIONS or MANAGE_EXPRESSIONS.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [soundId] - The ID of the soundboard sound.
  @GET('/guilds/{guild_id}/soundboard-sounds/{sound_id}')
  Future<SoundboardSoundResponse> getGuildSoundboardSound({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('sound_id') required SnowflakeType soundId,
  });

  /// Update guild soundboard sound.
  ///
  /// Updates a soundboard sound. Your own sounds need CREATE_EXPRESSIONS or MANAGE_EXPRESSIONS, other sounds need MANAGE_EXPRESSIONS.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [soundId] - The ID of the soundboard sound.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/guilds/{guild_id}/soundboard-sounds/{sound_id}')
  Future<SoundboardSoundResponse> updateGuildSoundboardSound({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('sound_id') required SnowflakeType soundId,
    @Body() GuildSoundboardSoundUpdateRequest? body,
  });

  /// Delete guild soundboard sound.
  ///
  /// Deletes a soundboard sound and its file. Your own sounds need CREATE_EXPRESSIONS or MANAGE_EXPRESSIONS, other sounds need MANAGE_EXPRESSIONS.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [soundId] - The ID of the soundboard sound.
  @DELETE('/guilds/{guild_id}/soundboard-sounds/{sound_id}')
  Future<void> deleteGuildSoundboardSound({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('sound_id') required SnowflakeType soundId,
  });

  /// List default soundboard sounds.
  ///
  /// Returns the soundboard sounds every user can use.
  @GET('/soundboard-default-sounds')
  Future<SoundboardDefaultSoundListResponse> listDefaultSoundboardSounds();

  /// Get soundboard sound guild.
  ///
  /// Returns the public presentation of the guild that owns the sound. The guild must be discoverable, otherwise this returns an unknown guild error.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [soundId] - The ID of the soundboard sound.
  @GET('/soundboard-sounds/{sound_id}/guild/{guild_id}')
  Future<GuildExpressionSourceGuildResponse> getSoundboardSoundGuild({
    @Path('guild_id') required SnowflakeType guildId,
    @Path('sound_id') required SnowflakeType soundId,
  });
}
