// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/entrance_sound_play_request.dart';
import '../models/snowflake_type.dart';
import '../models/update_voice_node_request.dart';
import '../models/voice_join_preview_request.dart';
import '../models/voice_join_preview_response.dart';
import '../models/voice_join_request.dart';
import '../models/voice_join_response.dart';
import '../models/voice_node_response.dart';

part 'voice_api.g.dart';

@RestApi()
abstract class VoiceApi {
  factory VoiceApi(Dio dio, {String? baseUrl}) = _VoiceApi;

  /// Play an entrance sound in a voice channel.
  ///
  /// Plays an entrance sound for the other users in a voice channel.
  ///
  /// [channelId] - The ID of the channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/voice/channels/{channel_id}/entrance-sound')
  Future<void> playEntranceSound({
    @Path('channel_id') required SnowflakeType channelId,
    @Body() required EntranceSoundPlayRequest body,
  });

  /// Join a voice server to the instance.
  ///
  /// Registers a new voice server with a join token.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/voice/join')
  Future<VoiceJoinResponse> createVoiceJoin({
    @Body() required VoiceJoinRequest body,
  });

  /// Preview joining a voice server.
  ///
  /// Shows what a voice server would get from a join token without using it.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/voice/join/preview')
  Future<VoiceJoinPreviewResponse> previewVoiceJoin({
    @Body() VoiceJoinPreviewRequest? body,
  });

  /// Get the calling voice server.
  ///
  /// Returns the voice server that signed the request.
  @GET('/voice/node')
  Future<VoiceNodeResponse> getVoiceNode();

  /// Update the calling voice server.
  ///
  /// Updates the voice server that signed the request.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/voice/node')
  Future<VoiceNodeResponse> updateVoiceNode({
    @Body() required UpdateVoiceNodeRequest body,
  });

  /// Remove the calling voice server.
  ///
  /// Removes the voice server that signed the request.
  @DELETE('/voice/node')
  Future<void> deleteVoiceNode();

  /// Report peer-to-peer connection outcomes.
  ///
  /// Deprecated and stores nothing.
  @Deprecated('This method is marked as deprecated')
  @POST('/voice/p2p/connection-reports')
  Future<void> createVoiceP2pConnectionReports();
}
