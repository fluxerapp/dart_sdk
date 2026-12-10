// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'dart:convert';

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/application_create_request.dart';
import '../models/application_list_response.dart';
import '../models/application_public_response.dart';
import '../models/application_response.dart';
import '../models/application_update_request.dart';
import '../models/applications_me_response.dart';
import '../models/authorize_consent_request.dart';
import '../models/bot_profile_response.dart';
import '../models/bot_profile_update_request.dart';
import '../models/bot_token_reset_response.dart';
import '../models/o_auth2_applications_me_response.dart';
import '../models/o_auth2_authorizations_bulk_revoke_request.dart';
import '../models/o_auth2_authorizations_list_response.dart';
import '../models/o_auth2_consent_response.dart';
import '../models/o_auth2_introspect_response.dart';
import '../models/o_auth2_me_response.dart';
import '../models/o_auth2_token_response.dart';
import '../models/o_auth2_user_info_response.dart';
import '../models/snowflake_type.dart';
import '../models/sudo_verification_schema.dart';
import '../models/token_type_hint.dart';

part 'o_auth2_api.g.dart';

@RestApi()
abstract class OAuth2Api {
  factory OAuth2Api(Dio dio, {String? baseUrl}) = _OAuth2Api;

  /// Get current bot application.
  ///
  /// Returns the application of the authenticated bot.
  @GET('/applications/@me')
  Future<ApplicationsMeResponse> getCurrentUserApplications();

  /// Get current OAuth2 user.
  ///
  /// Returns the authorization details of the current OAuth2 bearer token.
  @GET('/oauth2/@me')
  Future<OAuth2MeResponse> getCurrentUserOauth2();

  /// List user OAuth2 authorizations.
  ///
  /// Lists the applications the current user has authorized.
  @GET('/oauth2/@me/authorizations')
  Future<OAuth2AuthorizationsListResponse> listUserOauth2Authorizations();

  /// Bulk revoke OAuth2 authorizations.
  ///
  /// Revokes the access of several applications to the current user's account.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/oauth2/@me/authorizations/revoke')
  Future<void> bulkDeleteUserOauth2Authorizations({
    @Body() required OAuth2AuthorizationsBulkRevokeRequest body,
  });

  /// Revoke OAuth2 authorization.
  ///
  /// Revokes an application's access to the current user's account.
  ///
  /// [applicationId] - The ID of the application.
  @DELETE('/oauth2/@me/authorizations/{application_id}')
  Future<void> deleteUserOauth2Authorization({
    @Path('application_id') required SnowflakeType applicationId,
  });

  /// Create OAuth2 application.
  ///
  /// Creates a new OAuth2 application with a bot user.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/oauth2/applications')
  Future<ApplicationResponse> createOauthApplication({
    @Body() required ApplicationCreateRequest body,
  });

  /// Get current applications endpoint.
  ///
  /// Returns the applications of the current user, or the bot application for bot tokens.
  @GET('/oauth2/applications/@me')
  Future<OAuth2ApplicationsMeResponse> getOauthApplicationsMe();

  /// Get application.
  ///
  /// Returns an OAuth2 application owned by the current user.
  ///
  /// [id] - The ID of the application.
  @GET('/oauth2/applications/{id}')
  Future<ApplicationResponse> getOauthApplication({
    @Path('id') required SnowflakeType id,
  });

  /// Update application.
  ///
  /// Updates the settings of an OAuth2 application.
  ///
  /// [id] - The ID of the application.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/oauth2/applications/{id}')
  Future<ApplicationResponse> updateOauthApplication({
    @Path('id') required SnowflakeType id,
    @Body() ApplicationUpdateRequest? body,
  });

  /// Delete application.
  ///
  /// Permanently deletes an OAuth2 application. Requires sudo mode.
  ///
  /// [id] - The ID of the application.
  ///
  /// [body] - Name not received - field will be skipped.
  @DELETE('/oauth2/applications/{id}')
  Future<void> deleteOauthApplication({
    @Path('id') required SnowflakeType id,
    @Body() SudoVerificationSchema? body,
  });

  /// Update bot profile.
  ///
  /// Updates the profile of the bot user for an application.
  ///
  /// [id] - The ID of the application.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/oauth2/applications/{id}/bot')
  Future<BotProfileResponse> updateBotProfile({
    @Path('id') required SnowflakeType id,
    @Body() BotProfileUpdateRequest? body,
  });

  /// Reset bot token.
  ///
  /// Generates a new bot token and invalidates the old one. Requires sudo mode.
  ///
  /// [id] - The ID of the application.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/oauth2/applications/{id}/bot/reset-token')
  Future<BotTokenResetResponse> resetBotToken({
    @Path('id') required SnowflakeType id,
    @Body() SudoVerificationSchema? body,
  });

  /// Reset client secret.
  ///
  /// Generates a new client secret for an OAuth2 application. Requires sudo mode.
  ///
  /// [id] - The ID of the application.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/oauth2/applications/{id}/client-secret/reset')
  Future<ApplicationResponse> resetClientSecret({
    @Path('id') required SnowflakeType id,
    @Body() SudoVerificationSchema? body,
  });

  /// Get public application.
  ///
  /// Returns the public details of an OAuth2 application.
  ///
  /// [id] - The ID of the application.
  @GET('/oauth2/applications/{id}/public')
  Future<ApplicationPublicResponse> getPublicApplication({
    @Path('id') required SnowflakeType id,
  });

  /// Grant OAuth2 consent.
  ///
  /// Grants an OAuth2 application access to the requested scopes.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/oauth2/authorize/consent')
  Future<OAuth2ConsentResponse> provideOauth2Consent({
    @Body() required AuthorizeConsentRequest body,
  });

  /// Introspect OAuth2 token.
  ///
  /// Returns whether a token is active along with its metadata. Requires client authentication.
  ///
  /// [token] - The token to introspect.
  /// Name not received - field will be skipped.
  ///
  /// [clientId] - The application client ID.
  /// Name not received - field will be skipped.
  ///
  /// [clientSecret] - The application client secret.
  /// Name not received - field will be skipped.
  @MultiPart()
  @POST('/oauth2/introspect')
  Future<OAuth2IntrospectResponse> introspectOauth2Token({
    @Part(name: 'token') required String token,
    @Part(name: 'client_id') SnowflakeType? clientId,
    @Part(name: 'client_secret') String? clientSecret,
  });

  /// Exchange OAuth2 token.
  ///
  /// Exchanges an authorization code, refresh token or client credentials for an access token.
  ///
  /// [grantType] - Name not received - field will be skipped.
  ///
  /// [code] - The authorization code received from the authorize endpoint.
  /// Name not received - field will be skipped.
  ///
  /// [redirectUri] - The redirect URI used in the authorization request.
  /// Name not received - field will be skipped.
  ///
  /// [clientId] - The application client ID.
  /// Name not received - field will be skipped.
  ///
  /// [clientSecret] - The application client secret.
  /// Name not received - field will be skipped.
  ///
  /// [codeVerifier] - The PKCE code verifier for the authorization request.
  /// Name not received - field will be skipped.
  ///
  /// [refreshToken] - The refresh token to exchange for a new access token.
  /// Name not received - field will be skipped.
  @MultiPart()
  @POST('/oauth2/token')
  Future<OAuth2TokenResponse> exchangeOauth2Token({
    @Part(name: 'grant_type') String? grantType,
    @Part(name: 'code') String? code,
    @Part(name: 'redirect_uri') String? redirectUri,
    @Part(name: 'client_id') SnowflakeType? clientId,
    @Part(name: 'client_secret') String? clientSecret,
    @Part(name: 'code_verifier') String? codeVerifier,
    @Part(name: 'refresh_token') String? refreshToken,
  });

  /// Revoke OAuth2 token.
  ///
  /// Revokes an access or refresh token. Requires client authentication.
  ///
  /// [token] - The token to revoke.
  /// Name not received - field will be skipped.
  ///
  /// [clientId] - The application client ID.
  /// Name not received - field will be skipped.
  ///
  /// [clientSecret] - The application client secret.
  /// Name not received - field will be skipped.
  ///
  /// [tokenTypeHint] - Name not received - field will be skipped.
  @MultiPart()
  @POST('/oauth2/token/revoke')
  Future<void> revokeOauth2Token({
    @Part(name: 'token') required String token,
    @Part(name: 'client_id') SnowflakeType? clientId,
    @Part(name: 'client_secret') String? clientSecret,
    @Part(name: 'token_type_hint') TokenTypeHint? tokenTypeHint,
  });

  /// Get OAuth2 user information.
  ///
  /// Returns the user behind an access token. Requires the identify scope.
  @GET('/oauth2/userinfo')
  Future<OAuth2UserInfoResponse> getOauth2Userinfo();

  /// List user applications.
  ///
  /// Lists the OAuth2 applications owned by the current user.
  @GET('/users/@me/applications')
  Future<ApplicationListResponse> listUserApplications();
}
