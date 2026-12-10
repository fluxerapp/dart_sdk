// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/account_handoff_redeem_request.dart';
import '../models/account_handoff_request.dart';
import '../models/account_handoff_response.dart';
import '../models/auth_login_response.dart';
import '../models/auth_register_response.dart';
import '../models/auth_register_success_response.dart';
import '../models/auth_sessions_response.dart';
import '../models/auth_token_with_user_id_response.dart';
import '../models/authorize_ip_request.dart';
import '../models/captcha_challenge_response.dart';
import '../models/email_code_send_request.dart';
import '../models/email_code_send_response.dart';
import '../models/email_code_verify_request.dart';
import '../models/email_code_verify_response.dart';
import '../models/email_revert_request.dart';
import '../models/forgot_password_request.dart';
import '../models/handoff_cancel_request.dart';
import '../models/handoff_complete_request.dart';
import '../models/handoff_complete_response.dart';
import '../models/handoff_info_response.dart';
import '../models/handoff_initiate_request.dart';
import '../models/handoff_initiate_response.dart';
import '../models/handoff_status_request.dart';
import '../models/handoff_status_response.dart';
import '../models/identify_request.dart';
import '../models/identify_response.dart';
import '../models/ip_authorization_poll_response.dart';
import '../models/login_request.dart';
import '../models/logout_auth_sessions_with_verification_request.dart';
import '../models/mfa_ticket_request.dart';
import '../models/mfa_totp_request.dart';
import '../models/origin_handoff_create_request.dart';
import '../models/origin_handoff_create_response.dart';
import '../models/origin_handoff_redeem_request.dart';
import '../models/origin_handoff_redeem_response.dart';
import '../models/passkey_bridge_complete_request.dart';
import '../models/passkey_bridge_finish_response.dart';
import '../models/passkey_bridge_login_redeem_response.dart';
import '../models/passkey_bridge_login_start_request.dart';
import '../models/passkey_bridge_options_response.dart';
import '../models/passkey_bridge_redeem_request.dart';
import '../models/passkey_bridge_start_response.dart';
import '../models/recover_account_request.dart';
import '../models/recover_account_response.dart';
import '../models/register_request.dart';
import '../models/reset_password_request.dart';
import '../models/sign_in_link_request.dart';
import '../models/sso_complete_request.dart';
import '../models/sso_complete_response.dart';
import '../models/sso_start_request.dart';
import '../models/sso_start_response.dart';
import '../models/sso_status_response.dart';
import '../models/username_availability_response.dart';
import '../models/username_suggestions_request.dart';
import '../models/username_suggestions_response.dart';
import '../models/username_type.dart';
import '../models/validate_reset_password_token_response.dart';
import '../models/verify_email_request.dart';
import '../models/web_authn_authenticate_request.dart';
import '../models/web_authn_authentication_options_response.dart';
import '../models/web_authn_mfa_request.dart';

part 'auth_api.g.dart';

@RestApi()
abstract class AuthApi {
  factory AuthApi(Dio dio, {String? baseUrl}) = _AuthApi;

  /// Revoke admin access.
  ///
  /// Signs the current user out of the admin panel and revokes their admin API keys.
  @POST('/auth/admin-access/revoke')
  Future<void> revokeAdminAccess();

  /// Authorize IP address.
  ///
  /// Authorizes a new IP address with the code sent by email.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/authorize-ip')
  Future<void> authorizeIpAddress({@Body() required AuthorizeIpRequest body});

  /// Send a sign-in or sign-up code.
  ///
  /// Emails a sign-in or sign-up code for an identify ticket.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/email-code/send')
  Future<EmailCodeSendResponse> sendEmailCode({
    @Body() required EmailCodeSendRequest body,
  });

  /// Finish signing in or signing up with a code.
  ///
  /// Verifies an emailed code to sign in or create an account.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/email-code/verify')
  Future<EmailCodeVerifyResponse> verifyEmailCode({
    @Body() required EmailCodeVerifyRequest body,
  });

  /// Revert email change.
  ///
  /// Reverts a pending email change with the token sent to the old address.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/email-revert')
  Future<AuthTokenWithUserIdResponse> revertEmailChange({
    @Body() required EmailRevertRequest body,
  });

  /// Forgot password.
  ///
  /// Sends a password reset link to the account email address. Requires a solved captcha challenge.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/forgot')
  Future<void> forgotPassword({@Body() required ForgotPasswordRequest body});

  /// Complete handoff.
  ///
  /// Approves a pending handoff using its code.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/handoff/complete')
  Future<HandoffCompleteResponse?> completeHandoff({
    @Body() required HandoffCompleteRequest body,
  });

  /// Initiate handoff.
  ///
  /// Starts a handoff session for signing in on another device and returns its code.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/handoff/initiate')
  Future<HandoffInitiateResponse> initiateHandoff({
    @Body() HandoffInitiateRequest? body,
  });

  /// Cancel handoff.
  ///
  /// Cancels a handoff session and invalidates its code.
  ///
  /// [code] - The handoff code.
  ///
  /// [body] - Name not received - field will be skipped.
  @DELETE('/auth/handoff/{code}')
  Future<void> cancelHandoff({
    @Path('code') required String code,
    @Body() required HandoffCancelRequest body,
  });

  /// Deny handoff.
  ///
  /// Declines a pending handoff request.
  ///
  /// [code] - The handoff code.
  @POST('/auth/handoff/{code}/deny')
  Future<void> denyHandoff({@Path('code') required String code});

  /// Get handoff info.
  ///
  /// Returns device and location details of a pending handoff request.
  ///
  /// [code] - The handoff code.
  @GET('/auth/handoff/{code}/info')
  Future<HandoffInfoResponse> getHandoffInfo({
    @Path('code') required String code,
  });

  /// Get handoff status.
  ///
  /// Returns whether a handoff is completed or still pending.
  ///
  /// [code] - The handoff code.
  @GET('/auth/handoff/{code}/status')
  Future<HandoffStatusResponse> getHandoffStatus({
    @Path('code') required String code,
  });

  /// Get handoff status with secret.
  ///
  /// Returns the status of a handoff and the authentication token once it completes.
  ///
  /// [code] - The handoff code.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/handoff/{code}/status')
  Future<HandoffStatusResponse> getHandoffStatusWithSecret({
    @Path('code') required String code,
    @Body() required HandoffStatusRequest body,
  });

  /// Start signing in or signing up.
  ///
  /// Looks up an email address or username and returns a ticket for signing in or signing up.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/identify')
  Future<IdentifyResponse> identifyAccount({@Body() IdentifyRequest? body});

  /// Poll IP authorization.
  ///
  /// Returns whether an IP authorization request has been completed.
  ///
  /// [ticket] - The IP authorization ticket.
  @GET('/auth/ip-authorization/poll')
  Future<IpAuthorizationPollResponse> pollIpAuthorization({
    @Query('ticket') required String ticket,
  });

  /// Resend IP authorization.
  ///
  /// Sends a new IP authorization code by email.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/ip-authorization/resend')
  Future<void> resendIpAuthorization({@Body() required MfaTicketRequest body});

  /// Login account.
  ///
  /// Signs in with a login and password and returns a token or an MFA ticket. Requires a solved captcha challenge.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/login')
  Future<AuthLoginResponse> loginUser({@Body() required LoginRequest body});

  /// Login with TOTP.
  ///
  /// Completes an MFA sign-in with a TOTP code.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/login/mfa/totp')
  Future<AuthTokenWithUserIdResponse> loginWithTotp({
    @Body() required MfaTotpRequest body,
  });

  /// Login with WebAuthn MFA.
  ///
  /// Completes an MFA sign-in with a WebAuthn response.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/login/mfa/webauthn')
  Future<AuthTokenWithUserIdResponse> loginWithWebauthnMfa({
    @Body() required WebAuthnMfaRequest body,
  });

  /// Get WebAuthn MFA options.
  ///
  /// Returns the WebAuthn challenge for an MFA sign-in.
  ///
  /// [rpId] - Relying party ID to use instead of the one picked from the Origin header. Only the instance relying party and the migration relying party are honoured, and only on the official instance. Any other value is ignored.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/login/mfa/webauthn/authentication-options')
  Future<WebAuthnAuthenticationOptionsResponse> getWebauthnMfaOptions({
    @Body() required MfaTicketRequest body,
    @Query('rp_id') String? rpId,
  });

  /// Logout account.
  ///
  /// Ends the current session and invalidates its token.
  @POST('/auth/logout')
  Future<void> logoutUser();

  /// Create origin handoff.
  ///
  /// Stores encrypted client state for another first-party origin to redeem.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/origin-handoff')
  Future<OriginHandoffCreateResponse> createOriginHandoff({
    @Body() required OriginHandoffCreateRequest body,
  });

  /// Redeem origin handoff.
  ///
  /// Returns and deletes encrypted client state stored by an origin handoff.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/origin-handoff/redeem')
  Future<OriginHandoffRedeemResponse> redeemOriginHandoff({
    @Body() required OriginHandoffRedeemRequest body,
  });

  /// Start passkey bridge sign in.
  ///
  /// Starts a passkey bridge ceremony for sign in or two-factor.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/passkey-bridge')
  Future<PasskeyBridgeStartResponse> startPasskeyBridgeLogin({
    @Body() required PasskeyBridgeLoginStartRequest body,
  });

  /// Cancel passkey bridge.
  ///
  /// Cancels a pending passkey bridge ceremony.
  ///
  /// [ceremonyId] - Identifier of the passkey ceremony.
  @POST('/auth/passkey-bridge/{ceremony_id}/cancel')
  Future<PasskeyBridgeFinishResponse> cancelPasskeyBridge({
    @Path('ceremony_id') required String ceremonyId,
  });

  /// Complete passkey bridge.
  ///
  /// Verifies the WebAuthn response for a passkey bridge ceremony.
  ///
  /// [ceremonyId] - Identifier of the passkey ceremony.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/passkey-bridge/{ceremony_id}/complete')
  Future<PasskeyBridgeFinishResponse> completePasskeyBridge({
    @Path('ceremony_id') required String ceremonyId,
    @Body() required PasskeyBridgeCompleteRequest body,
  });

  /// Get passkey bridge options.
  ///
  /// Returns WebAuthn options for a pending passkey bridge ceremony.
  ///
  /// [ceremonyId] - Identifier of the passkey ceremony.
  @POST('/auth/passkey-bridge/{ceremony_id}/options')
  Future<PasskeyBridgeOptionsResponse> getPasskeyBridgeOptions({
    @Path('ceremony_id') required String ceremonyId,
  });

  /// Redeem passkey bridge sign in.
  ///
  /// Redeems a finished passkey bridge ceremony for sign in or two-factor.
  ///
  /// [ceremonyId] - Identifier of the passkey ceremony.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/passkey-bridge/{ceremony_id}/redeem')
  Future<PasskeyBridgeLoginRedeemResponse> redeemPasskeyBridgeLogin({
    @Path('ceremony_id') required String ceremonyId,
    @Body() required PasskeyBridgeRedeemRequest body,
  });

  /// Recover account with recovery kit.
  ///
  /// Sets a new password with the recovery key from a recovery kit. Requires a solved captcha challenge.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/recover')
  Future<RecoverAccountResponse> recoverAccount({
    @Body() required RecoverAccountRequest body,
  });

  /// Register account.
  ///
  /// Creates a new user account. Requires a solved captcha challenge.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/register')
  Future<AuthRegisterResponse> registerAccount({@Body() RegisterRequest? body});

  /// Start an account from the website.
  ///
  /// Starts an account from the website and returns a single-use code. Website server only.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/register/handoff')
  Future<AccountHandoffResponse> createAccountHandoff({
    @Body() required AccountHandoffRequest body,
  });

  /// Get the captcha challenge for creating an account from the website.
  ///
  /// Returns the captcha challenge for starting an account on the website. Website server only.
  @GET('/auth/register/handoff/challenge')
  Future<CaptchaChallengeResponse> getAccountHandoffChallenge();

  /// Create the account started on the website.
  ///
  /// Creates the account started on the website and signs in.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/register/handoff/redeem')
  Future<AuthRegisterSuccessResponse> redeemAccountHandoff({
    @Body() required AccountHandoffRedeemRequest body,
  });

  /// Reset password.
  ///
  /// Sets a new password with the token from the reset email.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/reset')
  Future<AuthLoginResponse> resetPassword({
    @Body() required ResetPasswordRequest body,
  });

  /// Validate reset password token.
  ///
  /// Checks whether a password reset token is valid without using it.
  ///
  /// [token] - Password reset token from email.
  @GET('/auth/reset/{token}')
  Future<ValidateResetPasswordTokenResponse> validateResetPasswordToken({
    @Path('token') required String token,
  });

  /// List auth sessions.
  ///
  /// Lists the active sessions of the current user.
  @GET('/auth/sessions')
  Future<AuthSessionsResponse> listAuthSessions();

  /// Logout all sessions.
  ///
  /// Ends all sessions of the current user. Requires sudo mode.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/sessions/logout')
  Future<void> logoutAllSessions({
    @Body() required LogoutAuthSessionsWithVerificationRequest body,
  });

  /// Redeem sign-in link.
  ///
  /// Signs in with a one-time sign-in link created by the instance operator.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/sign-in-link')
  Future<AuthTokenWithUserIdResponse> redeemSignInLink({
    @Body() required SignInLinkRequest body,
  });

  /// Complete SSO.
  ///
  /// Completes single sign-on with the authorization code from the provider.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/sso/complete')
  Future<SsoCompleteResponse> completeSso({
    @Body() required SsoCompleteRequest body,
  });

  /// Start SSO.
  ///
  /// Starts a single sign-on session and returns the provider URL.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/sso/start')
  Future<SsoStartResponse> startSso({@Body() SsoStartRequest? body});

  /// Get SSO status.
  ///
  /// Returns the current status of an SSO sign-in session.
  @GET('/auth/sso/status')
  Future<SsoStatusResponse> getSsoStatus();

  /// Check username availability.
  ///
  /// Checks whether a username is available for a new account.
  ///
  /// [username] - Username to check (1-32 characters).
  @GET('/auth/username-availability')
  Future<UsernameAvailabilityResponse> getUsernameAvailability({
    @Query('username') required UsernameType username,
  });

  /// Get username suggestions.
  ///
  /// Suggests usernames based on a display name.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/username-suggestions')
  Future<UsernameSuggestionsResponse> getUsernameSuggestions({
    @Body() required UsernameSuggestionsRequest body,
  });

  /// Verify email.
  ///
  /// Verifies the account email address with the code sent by email.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/verify')
  Future<void> verifyEmail({@Body() required VerifyEmailRequest body});

  /// Resend verification email.
  ///
  /// Sends a new email verification code.
  @POST('/auth/verify/resend')
  Future<void> resendVerificationEmail();

  /// Authenticate with WebAuthn.
  ///
  /// Signs in with a WebAuthn credential and returns an authentication token.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/auth/webauthn/authenticate')
  Future<AuthTokenWithUserIdResponse> authenticateWithWebauthn({
    @Body() required WebAuthnAuthenticateRequest body,
  });

  /// Get WebAuthn authentication options.
  ///
  /// Returns the WebAuthn challenge for passwordless sign-in.
  ///
  /// [rpId] - Relying party ID to use instead of the one picked from the Origin header. Only the instance relying party and the migration relying party are honoured, and only on the official instance. Any other value is ignored.
  @POST('/auth/webauthn/authentication-options')
  Future<WebAuthnAuthenticationOptionsResponse>
  getWebauthnAuthenticationOptions({@Query('rp_id') String? rpId});
}
