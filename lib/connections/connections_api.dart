// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/bluesky_authorize_request.dart';
import '../models/bluesky_authorize_response.dart';
import '../models/connection_list_response.dart';
import '../models/connection_provider_id_type.dart';
import '../models/connection_response.dart';
import '../models/connection_type.dart';
import '../models/connection_verification_response.dart';
import '../models/create_connection_request.dart';
import '../models/o_auth_connection_authorize_response.dart';
import '../models/reorder_connections_request.dart';
import '../models/update_connection_request.dart';
import '../models/verify_and_create_connection_request.dart';

part 'connections_api.g.dart';

@RestApi()
abstract class ConnectionsApi {
  factory ConnectionsApi(Dio dio, {String? baseUrl}) = _ConnectionsApi;

  /// List user connections.
  ///
  /// Lists the external service connections of the current user.
  @GET('/users/@me/connections')
  Future<ConnectionListResponse> listConnections();

  /// Initiate connection.
  ///
  /// Starts a new external service connection and returns verification steps.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/connections')
  Future<ConnectionVerificationResponse> initiateConnection({
    @Body() required CreateConnectionRequest body,
  });

  /// Start Bluesky OAuth flow.
  ///
  /// Starts the Bluesky OAuth flow and returns the authorization URL.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/connections/bluesky/authorize')
  Future<BlueskyAuthorizeResponse> authorizeBlueskyConnection({
    @Body() required BlueskyAuthorizeRequest body,
  });

  /// Start a provider connection.
  ///
  /// Starts connecting an account from an OAuth or OpenID Connect provider.
  ///
  /// [providerId] - Connection provider id: lowercase letters, digits, hyphens and underscores, up to 32 characters.
  @POST('/users/@me/connections/oauth/{provider_id}/authorize')
  Future<OAuthConnectionAuthorizeResponse> authorizeOauthConnection({
    @Path('provider_id') required ConnectionProviderIdType providerId,
  });

  /// Reorder connections.
  ///
  /// Sets the display order of connections for the current user.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/users/@me/connections/reorder')
  Future<void> reorderConnections({
    @Body() required ReorderConnectionsRequest body,
  });

  /// Verify and create connection.
  ///
  /// Verifies a pending connection and creates it.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/connections/verify')
  Future<ConnectionResponse> verifyAndCreateConnection({
    @Body() required VerifyAndCreateConnectionRequest body,
  });

  /// Update connection.
  ///
  /// Updates the visibility and sort order of a connection.
  ///
  /// [type] - The type of external connection.
  ///
  /// [connectionId] - The unique identifier of the connection.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/users/@me/connections/{type}/{connection_id}')
  Future<void> updateConnection({
    @Path('type') required ConnectionType type,
    @Path('connection_id') required String connectionId,
    @Body() UpdateConnectionRequest? body,
  });

  /// Delete connection.
  ///
  /// Removes an external service connection from the current user.
  ///
  /// [type] - The type of external connection.
  ///
  /// [connectionId] - The unique identifier of the connection.
  @DELETE('/users/@me/connections/{type}/{connection_id}')
  Future<void> deleteConnection({
    @Path('type') required ConnectionType type,
    @Path('connection_id') required String connectionId,
  });
}
