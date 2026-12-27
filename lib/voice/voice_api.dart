// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/entrance_sound_play_request.dart';
import '../models/snowflake_type.dart';
import '../models/update_voice_node_request.dart';
import '../models/voice_dave_public_key_match_request.dart';
import '../models/voice_dave_public_key_match_response.dart';
import '../models/voice_dave_public_key_upload_request.dart';
import '../models/voice_fluxer_voice_outcome_report_request.dart';
import '../models/voice_fluxer_voice_server_check_request.dart';
import '../models/voice_fluxer_voice_server_check_response.dart';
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

  /// Report how a voice session ended.
  ///
  /// Records which voice engine a session ran on, why the desktop native engine was not used or stopped, how the session ended and how smooth it was. The report identifies the voice connection it is about, which must come from a Fluxer voice server grant given to the caller in the last 24 hours, and each connection is counted by how its session ended: a later report for the same connection replaces one that reported a failure, and a connection whose session ended cleanly takes no further report. It has no user content and no per-user audio levels, and Fluxer counts it by engine, reason, outcome and operating system with no connection or user in the counts.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/voice/fluxer-voice/outcome-reports')
  Future<void> createVoiceFluxerVoiceOutcomeReport({
    @Body() required VoiceFluxerVoiceOutcomeReportRequest body,
  });

  /// Check whether a voice server is up.
  ///
  /// Checks the health of the Fluxer voice server a voice connection is resuming to, within one second, so a client whose resume does not open can distinguish a slow server from one that is gone. A server found down is no longer used for new placements, so a rejoin goes to another server. The connection must come from a Fluxer voice server grant given to the caller in the last 24 hours, and the endpoint must be the server that grant placed it on, the server that last reported it joined, or a server it was given a Go Live stream connection on in the last 24 hours. The check changes nothing about the connection or its voice state.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/voice/fluxer-voice/server-checks')
  Future<VoiceFluxerVoiceServerCheckResponse>
  createVoiceFluxerVoiceServerCheck({
    @Body() required VoiceFluxerVoiceServerCheckRequest body,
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
  /// Updates the voice server that signed the request. stopping marks it draining and down until it sends draining false again, so rejoins of its rooms go to another server. With evacuate and stop_grace_ms, when the features list evacuate, the API answers 202 and keeps the server up while it moves its calls to other servers.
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

  /// Publish voice public key.
  ///
  /// Publishes the DAVE identity public key of the current session with its self-signature, for end-to-end encrypted calls. Each account keeps up to 16 keys, and a new session past that replaces the least recently used one.
  ///
  /// [body] - Name not received - field will be skipped.
  @PUT('/voice/public-keys')
  Future<void> publishVoicePublicKey({
    @Body() required VoiceDavePublicKeyUploadRequest body,
  });

  /// Match voice public key.
  ///
  /// Checks whether a DAVE identity public key is one the selected user currently has published.
  ///
  /// [userId] - The ID of the user.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/voice/{user_id}/match-public-key')
  Future<VoiceDavePublicKeyMatchResponse> matchVoicePublicKey({
    @Path('user_id') required SnowflakeType userId,
    @Body() required VoiceDavePublicKeyMatchRequest body,
  });
}
