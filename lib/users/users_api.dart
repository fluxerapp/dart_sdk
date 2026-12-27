// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:retrofit/error_logger.dart';

import '../models/age_range_submit_request.dart';
import '../models/age_range_submit_response.dart';
import '../models/app_attest_challenge_request.dart';
import '../models/app_attest_challenge_response.dart';
import '../models/app_attest_key_register_request.dart';
import '../models/bulk_delete_self_messages_request.dart';
import '../models/bulk_ignore_friend_requests_request.dart';
import '../models/bulk_ignore_friend_requests_response.dart';
import '../models/channel_list_response.dart';
import '../models/channel_response.dart';
import '../models/claim_account_request.dart';
import '../models/claim_account_response.dart';
import '../models/create_gift_link_request.dart';
import '../models/create_gift_links_request.dart';
import '../models/create_gift_links_response.dart';
import '../models/create_private_channel_request.dart';
import '../models/date_of_birth_update_request.dart';
import '../models/date_of_birth_update_response.dart';
import '../models/disable_totp_request.dart';
import '../models/discriminator_type.dart';
import '../models/email_change_apply_request.dart';
import '../models/email_change_bounced_request_new_request.dart';
import '../models/email_change_bounced_verify_new_request.dart';
import '../models/email_change_request_new_request.dart';
import '../models/email_change_request_new_response.dart';
import '../models/email_change_start_response.dart';
import '../models/email_change_ticket_request.dart';
import '../models/email_change_verify_new_request.dart';
import '../models/email_change_verify_original_request.dart';
import '../models/email_change_verify_original_response.dart';
import '../models/email_token_response.dart';
import '../models/email_verification_code_response.dart';
import '../models/email_verification_confirm_request.dart';
import '../models/empty_body_request.dart';
import '../models/enable_mfa_totp_request.dart';
import '../models/entrance_sound_library_response.dart';
import '../models/entrance_sound_rename_request.dart';
import '../models/entrance_sound_response.dart';
import '../models/entrance_sound_selection_request.dart';
import '../models/entrance_sound_upload_request.dart';
import '../models/friend_request_by_tag_request.dart';
import '../models/friend_request_create_request.dart';
import '../models/gift_code_metadata_list_response.dart';
import '../models/gift_code_metadata_response.dart';
import '../models/guild_response.dart';
import '../models/guild_visit_list_response.dart';
import '../models/harvest_archive_response.dart';
import '../models/harvest_creation_response_schema.dart';
import '../models/harvest_download_url_response.dart';
import '../models/harvest_self_data_request.dart';
import '../models/harvest_status_response_schema.dart';
import '../models/harvest_status_response_schema_nullable.dart';
import '../models/legacy_sound_list_response.dart';
import '../models/mark_mentions_read_request.dart';
import '../models/message_list_response.dart';
import '../models/mfa_backup_codes_challenge_regenerate_request.dart';
import '../models/mfa_backup_codes_challenge_resend_request.dart';
import '../models/mfa_backup_codes_challenge_start_response.dart';
import '../models/mfa_backup_codes_challenge_verify_request.dart';
import '../models/mfa_backup_codes_challenge_verify_response.dart';
import '../models/mfa_backup_codes_request.dart';
import '../models/mfa_backup_codes_response.dart';
import '../models/mobile_devices_list_response.dart';
import '../models/passkey_bridge_redeem_request.dart';
import '../models/passkey_bridge_start_response.dart';
import '../models/passkey_bridge_sudo_redeem_response.dart';
import '../models/passkey_bridge_sudo_start_request.dart';
import '../models/passkey_migration_complete_request.dart';
import '../models/passkey_migration_response.dart';
import '../models/password_change_complete_request.dart';
import '../models/password_change_complete_response.dart';
import '../models/password_change_start_response.dart';
import '../models/password_change_ticket_request.dart';
import '../models/password_change_verify_request.dart';
import '../models/password_change_verify_response.dart';
import '../models/play_integrity_age_submit_request.dart';
import '../models/preload_messages_request.dart';
import '../models/preload_messages_response.dart';
import '../models/profile_badge_preview_request.dart';
import '../models/profile_badge_preview_response.dart';
import '../models/push_rotate_request.dart';
import '../models/push_subscribe_request.dart';
import '../models/push_subscribe_response.dart';
import '../models/push_subscriptions_list_response.dart';
import '../models/recovery_kit_create_response.dart';
import '../models/recovery_kit_status_response.dart';
import '../models/register_mobile_device_request.dart';
import '../models/register_mobile_device_response.dart';
import '../models/relationship_list_response.dart';
import '../models/relationship_nickname_update_request.dart';
import '../models/relationship_response.dart';
import '../models/relationship_type_put_request.dart';
import '../models/save_message_request.dart';
import '../models/saved_message_entry_list_response.dart';
import '../models/snowflake_type.dart';
import '../models/sso_start_response.dart';
import '../models/success_response.dart';
import '../models/sudo_email_code_response.dart';
import '../models/sudo_mfa_methods_response.dart';
import '../models/sudo_verification_schema.dart';
import '../models/unregister_mobile_device_request.dart';
import '../models/update_gift_claim_rules_request.dart';
import '../models/user_account_delete_request.dart';
import '../models/user_account_delete_response.dart';
import '../models/user_guild_settings_response.dart';
import '../models/user_guild_settings_update_request.dart';
import '../models/user_note_response.dart';
import '../models/user_note_update_request.dart';
import '../models/user_notes_record_response.dart';
import '../models/user_partial_response.dart';
import '../models/user_password_update_request.dart';
import '../models/user_password_update_response.dart';
import '../models/user_private_response.dart';
import '../models/user_profile_full_response.dart';
import '../models/user_settings_response.dart';
import '../models/user_settings_update_request.dart';
import '../models/user_tag_check_response.dart';
import '../models/user_update_response.dart';
import '../models/user_update_with_verification_request.dart';
import '../models/username_type.dart';
import '../models/voice_activity_sharing_update_request.dart';
import '../models/web_authn_challenge_response.dart';
import '../models/web_authn_credential_list_response.dart';
import '../models/web_authn_credential_update_request.dart';
import '../models/web_authn_register_request.dart';
import '../models/web_authn_two_factor_request.dart';
import '../models/web_authn_two_factor_response.dart';
import '../models/with_saved_query_type.dart';

part 'users_api.g.dart';

@RestApi()
abstract class UsersApi {
  factory UsersApi(Dio dio, {String? baseUrl}) = _UsersApi;

  /// Download data harvest archive.
  ///
  /// Downloads a completed data export with a signed link.
  ///
  /// [harvestId] - The ID of the harvest request.
  ///
  /// [token] - The signed download token from the harvest download URL.
  @GET('/harvest-downloads/{harvest_id}')
  Future<HarvestArchiveResponse> downloadDataHarvestArchive({
    @Path('harvest_id') required SnowflakeType harvestId,
    @Query('token') required String token,
  });

  /// Get current user profile.
  ///
  /// Returns the profile and account details of the current user.
  @GET('/users/@me')
  Future<UserPrivateResponse> getCurrentUser();

  /// Update current user profile.
  ///
  /// Updates the current user's profile and account details.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/users/@me')
  Future<UserUpdateResponse> updateCurrentUser({
    @Body() UserUpdateWithVerificationRequest? body,
  });

  /// Remove the stored age range.
  ///
  /// Removes the stored age range from the current user and returns the updated user.
  @DELETE('/users/@me/age-range')
  Future<UserPrivateResponse> removeAgeRange();

  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/age-range')
  Future<AgeRangeSubmitResponse> submitAgeRange({
    @Body() required AgeRangeSubmitRequest body,
  });

  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/age-range/play-integrity')
  Future<AgeRangeSubmitResponse> submitPlayIntegrityAgeRange({
    @Body() required PlayIntegrityAgeSubmitRequest body,
  });

  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/app-attest/challenge')
  Future<AppAttestChallengeResponse> createAppAttestChallenge({
    @Body() required AppAttestChallengeRequest body,
  });

  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/app-attest/keys')
  Future<void> registerAppAttestKey({
    @Body() required AppAttestKeyRegisterRequest body,
  });

  /// Forget authorized IPs for current user.
  ///
  /// Clears all authorized IP addresses of the current user. Requires sudo mode.
  ///
  /// [body] - Name not received - field will be skipped.
  @DELETE('/users/@me/authorized-ips')
  Future<void> forgetAuthorizedIps({@Body() SudoVerificationSchema? body});

  /// List private channels.
  ///
  /// Lists the direct message channels of the current user.
  @GET('/users/@me/channels')
  Future<ChannelListResponse> listPrivateChannels();

  /// Create private channel.
  ///
  /// Opens a direct message or group direct message channel.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/channels')
  Future<ChannelResponse> createPrivateChannel({
    @Body() required CreatePrivateChannelRequest body,
  });

  /// Preload messages for channels (alternative).
  ///
  /// Returns recent messages for several channels at once through the alternative path.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/channels/messages/preload')
  Future<PreloadMessagesResponse> preloadMessagesForChannelsAlt({
    @Body() required PreloadMessagesRequest body,
  });

  /// Pin direct message channel.
  ///
  /// Pins a direct message channel for the current user.
  ///
  /// [channelId] - The ID of the channel.
  @PUT('/users/@me/channels/{channel_id}/pin')
  Future<void> pinDirectMessageChannel({
    @Path('channel_id') required SnowflakeType channelId,
  });

  /// Unpin direct message channel.
  ///
  /// Unpins a direct message channel for the current user.
  ///
  /// [channelId] - The ID of the channel.
  @DELETE('/users/@me/channels/{channel_id}/pin')
  Future<void> unpinDirectMessageChannel({
    @Path('channel_id') required SnowflakeType channelId,
  });

  /// Claim an account created without credentials.
  ///
  /// Adds an email address or password to an account created without credentials.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/claim')
  Future<ClaimAccountResponse> claimAccount({
    @Body() ClaimAccountRequest? body,
  });

  /// Set date of birth.
  ///
  /// Sets the current user's date of birth once.
  ///
  /// [body] - Name not received - field will be skipped.
  @PUT('/users/@me/date-of-birth')
  Future<DateOfBirthUpdateResponse> setUserDateOfBirth({
    @Body() required DateOfBirthUpdateRequest body,
  });

  /// Skip the date of birth.
  ///
  /// Skips the date of birth step when the instance allows it.
  @POST('/users/@me/date-of-birth/skip')
  Future<DateOfBirthUpdateResponse> skipUserDateOfBirth();

  /// Delete current user account.
  ///
  /// Schedules the current user's account for deletion. Requires sudo mode.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/delete')
  Future<UserAccountDeleteResponse> deleteCurrentUserAccount({
    @Body() UserAccountDeleteRequest? body,
  });

  /// Disable current user account.
  ///
  /// Disables the current user's account until the next sign-in. Requires sudo mode.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/disable')
  Future<void> disableCurrentUserAccount({
    @Body() SudoVerificationSchema? body,
  });

  /// Apply a verified email change.
  ///
  /// Applies a verified email change to the current user. Requires sudo mode.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/email-change/apply')
  Future<UserPrivateResponse> applyEmailChange({
    @Body() required EmailChangeApplyRequest body,
  });

  /// Request replacement email for bounced address.
  ///
  /// Sends a verification code to a replacement for a bounced email address.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/email-change/bounced/request-new')
  Future<EmailChangeRequestNewResponse> requestBouncedEmailReplacement({
    @Body() required EmailChangeBouncedRequestNewRequest body,
  });

  /// Resend replacement email code.
  ///
  /// Resends the verification code to the replacement email address.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/email-change/bounced/resend-new')
  Future<void> resendBouncedEmailReplacementCode({
    @Body() required EmailChangeTicketRequest body,
  });

  /// Verify replacement email for bounced address.
  ///
  /// Verifies the replacement email address and updates the account email.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/email-change/bounced/verify-new')
  Future<UserPrivateResponse> verifyBouncedEmailReplacement({
    @Body() required EmailChangeBouncedVerifyNewRequest body,
  });

  /// Request new email address.
  ///
  /// Sends a confirmation code to the new email address.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/email-change/request-new')
  Future<EmailChangeRequestNewResponse> requestNewEmailAddress({
    @Body() required EmailChangeRequestNewRequest body,
  });

  /// Resend new email confirmation.
  ///
  /// Resends the confirmation code to the new email address.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/email-change/resend-new')
  Future<void> resendNewEmailConfirmation({
    @Body() required EmailChangeTicketRequest body,
  });

  /// Resend original email confirmation.
  ///
  /// Resends the confirmation code to the current email address.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/email-change/resend-original')
  Future<void> resendOriginalEmailConfirmation({
    @Body() required EmailChangeTicketRequest body,
  });

  /// Start email change.
  ///
  /// Starts an email change and returns a ticket for the next steps.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/email-change/start')
  Future<EmailChangeStartResponse> startEmailChange({
    @Body() EmptyBodyRequest? body,
  });

  /// Verify new email address.
  ///
  /// Verifies the new email address and returns an email token.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/email-change/verify-new')
  Future<EmailTokenResponse> verifyNewEmailAddress({
    @Body() required EmailChangeVerifyNewRequest body,
  });

  /// Verify original email address.
  ///
  /// Verifies the current email address with the code sent to it.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/email-change/verify-original')
  Future<EmailChangeVerifyOriginalResponse> verifyOriginalEmailAddress({
    @Body() required EmailChangeVerifyOriginalRequest body,
  });

  /// Confirm the email address with a code.
  ///
  /// Confirms the email address on the account with the emailed code.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/email-verification/confirm')
  Future<UserPrivateResponse> confirmEmailVerification({
    @Body() required EmailVerificationConfirmRequest body,
  });

  /// Send an email confirmation code.
  ///
  /// Emails a code to confirm the email address on the account.
  @POST('/users/@me/email-verification/send')
  Future<EmailVerificationCodeResponse> sendEmailVerificationCode();

  /// Set the active entrance sound for a scope.
  ///
  /// Sets or clears the entrance sound for one scope.
  ///
  /// [body] - Name not received - field will be skipped.
  @PUT('/users/@me/entrance-sound-selections')
  Future<void> setEntranceSoundSelection({
    @Body() required EntranceSoundSelectionRequest body,
  });

  /// List the user's entrance sound library.
  ///
  /// Lists the saved entrance sounds of the current user and their selections.
  @GET('/users/@me/entrance-sounds')
  Future<EntranceSoundLibraryResponse> listEntranceSounds();

  /// Upload an entrance sound.
  ///
  /// Uploads a short audio clip as an entrance sound.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/entrance-sounds')
  Future<EntranceSoundResponse> uploadEntranceSound({
    @Body() required EntranceSoundUploadRequest body,
  });

  /// Rename an entrance sound.
  ///
  /// Renames an entrance sound.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/users/@me/entrance-sounds/{sound_id}')
  Future<EntranceSoundResponse> renameEntranceSound({
    @Path('sound_id') required SnowflakeType soundId,
    @Body() required EntranceSoundRenameRequest body,
  });

  /// Delete an entrance sound.
  ///
  /// Deletes an entrance sound and clears any selections using it.
  @DELETE('/users/@me/entrance-sounds/{sound_id}')
  Future<void> deleteEntranceSound({
    @Path('sound_id') required SnowflakeType soundId,
  });

  /// List user gifts.
  ///
  /// Lists the gift codes created by the current user.
  ///
  /// [xFluxerCapabilities] - Comma-separated client capabilities. A client that lists gift_links gets each gift as it is. Without it, every unredeemed gift with no working link gets one, and code holds the link code, so the client shares a link that works.
  @GET('/users/@me/gifts')
  Future<GiftCodeMetadataListResponse> listUserGifts({
    @Header('x-fluxer-capabilities') String? xFluxerCapabilities,
  });

  /// Create gift links in bulk.
  ///
  /// Creates links for up to 99 gifts at once.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/gifts/links')
  Future<CreateGiftLinksResponse> createUserGiftLinks({
    @Body() required CreateGiftLinksRequest body,
  });

  /// Update gift claim rules.
  ///
  /// Sets who can claim an unredeemed gift of the current user.
  ///
  /// [code] - The gift code.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/users/@me/gifts/{code}')
  Future<GiftCodeMetadataResponse> updateUserGiftClaimRules({
    @Path('code') required String code,
    @Body() UpdateGiftClaimRulesRequest? body,
  });

  /// Create gift link.
  ///
  /// Creates a new link for an unredeemed gift and stops the previous one.
  ///
  /// [code] - The gift code.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/gifts/{code}/link')
  Future<GiftCodeMetadataResponse> createUserGiftLink({
    @Path('code') required String code,
    @Body() CreateGiftLinkRequest? body,
  });

  /// Stop gift link.
  ///
  /// Stops the link of an unredeemed gift.
  ///
  /// [code] - The gift code.
  @DELETE('/users/@me/gifts/{code}/link')
  Future<GiftCodeMetadataResponse> deleteUserGiftLink({
    @Path('code') required String code,
  });

  /// List guild visits.
  ///
  /// Lists the guilds the current user is visiting.
  @GET('/users/@me/guild-visits')
  Future<GuildVisitListResponse> listMyGuildVisits();

  /// Stop visiting a guild.
  ///
  /// Ends a visit to a guild.
  ///
  /// [guildId] - The ID of the guild.
  @DELETE('/users/@me/guild-visits/{guild_id}')
  Future<void> leaveGuildVisit({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Join a visited guild.
  ///
  /// Turns a guild visit into membership.
  ///
  /// [guildId] - The ID of the guild.
  @POST('/users/@me/guild-visits/{guild_id}/join')
  Future<GuildResponse> joinVisitedGuild({
    @Path('guild_id') required SnowflakeType guildId,
  });

  /// Update DM notification settings.
  ///
  /// Updates notification settings for direct messages and group DMs.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/users/@me/guilds/@me/settings')
  Future<UserGuildSettingsResponse> updateDmNotificationSettings({
    @Body() UserGuildSettingsUpdateRequest? body,
  });

  /// Update guild settings for user.
  ///
  /// Updates the current user's settings for a guild, such as notifications.
  ///
  /// [guildId] - The ID of the guild.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/users/@me/guilds/{guild_id}/settings')
  Future<UserGuildSettingsResponse> updateGuildSettingsForUser({
    @Path('guild_id') required SnowflakeType guildId,
    @Body() UserGuildSettingsUpdateRequest? body,
  });

  /// Request data harvest.
  ///
  /// Requests an export of all of the current user's data.
  @POST('/users/@me/harvest')
  Future<HarvestCreationResponseSchema> requestDataHarvest();

  /// Request filtered data harvest.
  ///
  /// Requests an export of the current user's data with message filters.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/harvest/filtered')
  Future<HarvestCreationResponseSchema> requestFilteredDataHarvest({
    @Body() HarvestSelfDataRequest? body,
  });

  /// Get latest data harvest.
  ///
  /// Returns the current user's most recent data export.
  @GET('/users/@me/harvest/latest')
  Future<HarvestStatusResponseSchemaNullable?> getLatestDataHarvest();

  /// Get data harvest status.
  ///
  /// Returns the status of a data export.
  ///
  /// [harvestId] - The ID of the harvest request.
  @GET('/users/@me/harvest/{harvest_id}')
  Future<HarvestStatusResponseSchema> getDataHarvestStatus({
    @Path('harvest_id') required SnowflakeType harvestId,
  });

  /// Get data harvest download URL.
  ///
  /// Returns a temporary download URL for a completed data export.
  ///
  /// [harvestId] - The ID of the harvest request.
  @GET('/users/@me/harvest/{harvest_id}/download')
  Future<HarvestDownloadUrlResponse> getDataHarvestDownloadUrl({
    @Path('harvest_id') required SnowflakeType harvestId,
  });

  /// List your legacy sounds.
  ///
  /// Returns the entrance sounds you had before the soundboard as soundboard sound objects without a guild_id. A legacy sound can only be your own join_sound, with guild_id 0. It cannot be sent, shared or used by anyone else, and no route creates or edits one. Empty for users who never had an entrance sound.
  @GET('/users/@me/legacy-sounds')
  Future<LegacySoundListResponse> listLegacySounds();

  /// Delete a legacy sound.
  ///
  /// Deletes one of your legacy sounds and its audio, and clears every join_sound of yours that pointed at it, with a USER_GUILD_SETTINGS_UPDATE for each changed settings row.
  ///
  /// [soundId] - The ID of the soundboard sound.
  @DELETE('/users/@me/legacy-sounds/{sound_id}')
  Future<void> deleteLegacySound({
    @Path('sound_id') required SnowflakeType soundId,
  });

  /// List mentions for current user.
  ///
  /// Lists recent messages that mention the current user.
  ///
  /// [limit] - Maximum number of mentions to return (1-100, default 25).
  ///
  /// [roles] - Whether to include role mentions.
  ///
  /// [everyone] - Whether to include @everyone mentions.
  ///
  /// [guilds] - Whether to include guild mentions.
  ///
  /// [before] - Get mentions before this message ID.
  ///
  /// [guildId] - Community to list mentions from when guilds is false.
  ///
  /// [withSaved] - Whether to include the saved field on each returned message, telling if the current user saved it. Ignored for bots.
  @GET('/users/@me/mentions')
  Future<MessageListResponse> listMentionsForCurrentUser({
    @Query('before') SnowflakeType? before,
    @Query('guild_id') SnowflakeType? guildId,
    @Query('with_saved') WithSavedQueryType? withSaved,
    @Query('limit') String? limit = '25',
    @Query('roles') String? roles = 'false',
    @Query('everyone') String? everyone = 'false',
    @Query('guilds') String? guilds = 'false',
  });

  /// Mark mentions read.
  ///
  /// Removes several messages from the current user's mentions.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/mentions/read')
  Future<void> markMentionsRead({
    @Body() required MarkMentionsReadRequest body,
  });

  /// Delete mention.
  ///
  /// Removes a message from the current user's mentions.
  ///
  /// [messageId] - The ID of the message.
  @DELETE('/users/@me/mentions/{message_id}')
  Future<void> deleteMention({
    @Path('message_id') required SnowflakeType messageId,
  });

  /// Delete my messages with optional filters.
  ///
  /// Deletes the current user's messages, optionally filtered by date and context. Requires sudo mode.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/messages/bulk-delete-mine')
  Future<void> bulkDeleteMyMessages({
    @Body() BulkDeleteSelfMessagesRequest? body,
  });

  /// Request bulk message deletion.
  ///
  /// Requests deletion of all messages sent by the current user. Requires sudo mode.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/messages/delete')
  Future<void> requestBulkMessageDeletion({
    @Body() SudoVerificationSchema? body,
  });

  /// Cancel bulk message deletion.
  ///
  /// Cancels a pending bulk message deletion.
  @DELETE('/users/@me/messages/delete')
  Future<SuccessResponse> cancelBulkMessageDeletion();

  /// Get backup codes for multi-factor authentication.
  ///
  /// Generates new MFA backup codes and invalidates the old ones. Requires sudo mode.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/mfa/backup-codes')
  Future<MfaBackupCodesResponse> getBackupCodesMfa({
    @Body() required MfaBackupCodesRequest body,
  });

  /// Start backup codes challenge.
  ///
  /// Starts an email challenge for viewing the existing backup codes.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/mfa/backup-codes/challenge')
  Future<MfaBackupCodesChallengeStartResponse> startBackupCodesChallenge({
    @Body() EmptyBodyRequest? body,
  });

  /// Regenerate backup codes with a verified challenge.
  ///
  /// Replaces the backup codes using a verified backup codes challenge.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/mfa/backup-codes/challenge/regenerate')
  Future<MfaBackupCodesResponse> regenerateBackupCodesChallenge({
    @Body() required MfaBackupCodesChallengeRegenerateRequest body,
  });

  /// Resend backup codes challenge code.
  ///
  /// Resends the email code for a backup codes challenge.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/mfa/backup-codes/challenge/resend')
  Future<void> resendBackupCodesChallenge({
    @Body() required MfaBackupCodesChallengeResendRequest body,
  });

  /// Verify backup codes challenge code.
  ///
  /// Verifies a backup codes challenge code and returns the existing backup codes.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/mfa/backup-codes/challenge/verify')
  Future<MfaBackupCodesChallengeVerifyResponse> verifyBackupCodesChallenge({
    @Body() required MfaBackupCodesChallengeVerifyRequest body,
  });

  /// Disable TOTP multi-factor authentication.
  ///
  /// Disables TOTP two-factor authentication on the current account. Requires sudo mode.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/mfa/totp/disable')
  Future<void> disableTotpMfa({@Body() required DisableTotpRequest body});

  /// Enable TOTP multi-factor authentication.
  ///
  /// Enables TOTP two-factor authentication and returns backup codes. Requires sudo mode.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/mfa/totp/enable')
  Future<MfaBackupCodesResponse> enableTotpMfa({
    @Body() required EnableMfaTotpRequest body,
  });

  /// List WebAuthn credentials.
  ///
  /// Lists the WebAuthn credentials registered to the current user.
  @GET('/users/@me/mfa/webauthn/credentials')
  Future<WebAuthnCredentialListResponse> listWebauthnCredentials();

  /// Register WebAuthn credential.
  ///
  /// Registers a new WebAuthn credential on the current account.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/mfa/webauthn/credentials')
  Future<void> registerWebauthnCredential({
    @Body() required WebAuthnRegisterRequest body,
  });

  /// Get WebAuthn registration options.
  ///
  /// Returns the challenge for registering a new WebAuthn credential. Requires sudo mode.
  ///
  /// [rpId] - Relying party ID to use instead of the one picked from the Origin header. Only the instance relying party and the migration relying party are honoured, and only on the official instance. Any other value is ignored.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/mfa/webauthn/credentials/registration-options')
  Future<WebAuthnChallengeResponse> getWebauthnRegistrationOptions({
    @Query('rp_id') String? rpId,
    @Body() SudoVerificationSchema? body,
  });

  /// Update WebAuthn credential.
  ///
  /// Updates a registered WebAuthn credential. Requires sudo mode.
  ///
  /// [credentialId] - The ID of the WebAuthn credential.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/users/@me/mfa/webauthn/credentials/{credential_id}')
  Future<void> updateWebauthnCredential({
    @Path('credential_id') required String credentialId,
    @Body() required WebAuthnCredentialUpdateRequest body,
  });

  /// Delete WebAuthn credential.
  ///
  /// Removes a WebAuthn credential from the current account. Requires sudo mode.
  ///
  /// [credentialId] - The ID of the WebAuthn credential.
  ///
  /// [body] - Name not received - field will be skipped.
  @DELETE('/users/@me/mfa/webauthn/credentials/{credential_id}')
  Future<void> deleteWebauthnCredential({
    @Path('credential_id') required String credentialId,
    @Body() SudoVerificationSchema? body,
  });

  /// Get pending passkey update.
  ///
  /// Returns the passkey this session can move to the new domain, or null.
  @GET('/users/@me/mfa/webauthn/migration')
  Future<PasskeyMigrationResponse> getWebauthnMigration();

  /// Complete passkey update.
  ///
  /// Registers the replacement passkey for a pending passkey update.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/mfa/webauthn/migration')
  Future<void> completeWebauthnMigration({
    @Body() required PasskeyMigrationCompleteRequest body,
  });

  /// Get passkey update registration options.
  ///
  /// Returns registration options for the passkey that replaces the pending one.
  @POST('/users/@me/mfa/webauthn/migration/registration-options')
  Future<WebAuthnChallengeResponse> getWebauthnMigrationRegistrationOptions();

  /// Set WebAuthn two-factor authentication.
  ///
  /// Sets whether passkeys are required as a second factor for password sign-in.
  ///
  /// [body] - Name not received - field will be skipped.
  @PUT('/users/@me/mfa/webauthn/two-factor')
  Future<WebAuthnTwoFactorResponse> setWebauthnTwoFactor({
    @Body() required WebAuthnTwoFactorRequest body,
  });

  /// Register mobile push device.
  ///
  /// Registers a mobile device for push notifications.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/mobile-devices')
  Future<RegisterMobileDeviceResponse> registerMobilePushDevice({
    @Body() required RegisterMobileDeviceRequest body,
  });

  /// List mobile push devices.
  ///
  /// Lists the mobile push devices registered for the current user.
  @GET('/users/@me/mobile-devices')
  Future<MobileDevicesListResponse> listMobilePushDevices();

  /// Unregister mobile push device.
  ///
  /// Deletes a registered mobile push device by its platform token.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/mobile-devices/unregister')
  Future<SuccessResponse> unregisterMobilePushDevice({
    @Body() required UnregisterMobileDeviceRequest body,
  });

  /// Delete mobile push device.
  ///
  /// Deletes a registered mobile push device by its ID.
  ///
  /// [deviceId] - The ID of the mobile push device.
  @DELETE('/users/@me/mobile-devices/{device_id}')
  Future<SuccessResponse> deleteMobilePushDevice({
    @Path('device_id') required String deviceId,
  });

  /// List current user notes.
  ///
  /// Lists the private notes the current user has written about other users.
  @GET('/users/@me/notes')
  Future<UserNotesRecordResponse> listCurrentUserNotes();

  /// Get note on user.
  ///
  /// Returns the current user's private note on a user.
  ///
  /// [targetId] - The ID of the target user.
  @GET('/users/@me/notes/{target_id}')
  Future<UserNoteResponse> getNoteOnUser({
    @Path('target_id') required SnowflakeType targetId,
  });

  /// Set note on user.
  ///
  /// Sets or clears the current user's private note on a user.
  ///
  /// [targetId] - The ID of the target user.
  ///
  /// [body] - Name not received - field will be skipped.
  @PUT('/users/@me/notes/{target_id}')
  Future<void> setNoteOnUser({
    @Path('target_id') required SnowflakeType targetId,
    @Body() UserNoteUpdateRequest? body,
  });

  /// Start passkey bridge sudo verification.
  ///
  /// Starts a passkey bridge ceremony for sudo verification.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/passkey-bridge')
  Future<PasskeyBridgeStartResponse> startPasskeyBridgeSudo({
    @Body() required PasskeyBridgeSudoStartRequest body,
  });

  /// Redeem passkey bridge sudo verification.
  ///
  /// Redeems a finished passkey bridge ceremony for a sudo mode token.
  ///
  /// [ceremonyId] - Identifier of the passkey ceremony.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/passkey-bridge/{ceremony_id}/redeem')
  Future<PasskeyBridgeSudoRedeemResponse> redeemPasskeyBridgeSudo({
    @Path('ceremony_id') required String ceremonyId,
    @Body() required PasskeyBridgeRedeemRequest body,
  });

  /// Change password.
  ///
  /// Changes the password on instances that use username sign-in. Requires sudo mode.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/password')
  Future<UserPasswordUpdateResponse> updateCurrentUserPassword({
    @Body() required UserPasswordUpdateRequest body,
  });

  /// Complete password change.
  ///
  /// Sets the new password after email verification and returns a new session token.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/password-change/complete')
  Future<PasswordChangeCompleteResponse> completePasswordChange({
    @Body() required PasswordChangeCompleteRequest body,
  });

  /// Resend password change verification code.
  ///
  /// Resends the verification code for a password change.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/password-change/resend')
  Future<void> resendPasswordChangeCode({
    @Body() required PasswordChangeTicketRequest body,
  });

  /// Start password change.
  ///
  /// Starts a password change and emails a verification code.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/password-change/start')
  Future<PasswordChangeStartResponse> startPasswordChange({
    @Body() EmptyBodyRequest? body,
  });

  /// Verify password change code.
  ///
  /// Verifies the password change code and returns a proof token.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/password-change/verify')
  Future<PasswordChangeVerifyResponse> verifyPasswordChangeCode({
    @Body() required PasswordChangeVerifyRequest body,
  });

  @POST('/users/@me/play-integrity/challenge')
  Future<AppAttestChallengeResponse> createPlayIntegrityChallenge();

  /// Preload messages for channels.
  ///
  /// Returns recent messages for several channels at once.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/preload-messages')
  Future<PreloadMessagesResponse> preloadMessagesForChannels({
    @Body() required PreloadMessagesRequest body,
  });

  /// Reset current user premium state.
  ///
  /// Clears premium status from the current user. Staff only.
  @POST('/users/@me/premium/reset')
  Future<void> resetCurrentUserPremiumState();

  /// Preview profile badges.
  ///
  /// Previews the current user's profile badges with the given settings without saving them.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/profile-badges/preview')
  Future<ProfileBadgePreviewResponse> previewProfileBadges({
    @Body() ProfileBadgePreviewRequest? body,
  });

  /// Rotate a push notification subscription.
  ///
  /// Replaces a Web Push subscription whose endpoint the browser has rotated.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/push/rotate')
  Future<PushSubscribeResponse> rotatePushSubscription({
    @Body() required PushRotateRequest body,
  });

  /// Subscribe to push notifications.
  ///
  /// Registers a Web Push subscription for the current user.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/push/subscribe')
  Future<PushSubscribeResponse> subscribeToPushNotifications({
    @Body() required PushSubscribeRequest body,
  });

  /// List push subscriptions.
  ///
  /// Lists the Web Push subscriptions of the current user.
  @GET('/users/@me/push/subscriptions')
  Future<PushSubscriptionsListResponse> listPushSubscriptions();

  /// Unsubscribe from push notifications.
  ///
  /// Removes a Web Push subscription from the current user.
  ///
  /// [subscriptionId] - The ID of the push subscription.
  @DELETE('/users/@me/push/subscriptions/{subscription_id}')
  Future<SuccessResponse> unsubscribeFromPushNotifications({
    @Path('subscription_id') required String subscriptionId,
  });

  /// Get recovery kit status.
  ///
  /// Returns whether the current account has a recovery kit and when it was created.
  @GET('/users/@me/recovery-kit')
  Future<RecoveryKitStatusResponse> getRecoveryKitStatus();

  /// Create recovery kit.
  ///
  /// Creates a recovery kit and returns its recovery key. Requires sudo mode.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/recovery-kit')
  Future<RecoveryKitCreateResponse> createRecoveryKit({
    @Body() SudoVerificationSchema? body,
  });

  /// List user relationships.
  ///
  /// Lists the friends, friend requests and blocked users of the current user.
  @GET('/users/@me/relationships')
  Future<RelationshipListResponse> listUserRelationships();

  /// Send friend request by tag.
  ///
  /// Sends a friend request to a user by username tag.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/relationships')
  Future<RelationshipResponse> sendFriendRequestByTag({
    @Body() required FriendRequestByTagRequest body,
  });

  /// Bulk ignore friend requests.
  ///
  /// Ignores several incoming friend requests at once.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/relationships/bulk-ignore')
  Future<BulkIgnoreFriendRequestsResponse> bulkIgnoreFriendRequests({
    @Body() BulkIgnoreFriendRequestsRequest? body,
  });

  /// Send friend request.
  ///
  /// Sends a friend request to a user by ID.
  ///
  /// [userId] - The ID of the user.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/relationships/{user_id}')
  Future<RelationshipResponse> sendFriendRequest({
    @Path('user_id') required SnowflakeType userId,
    @Body() FriendRequestCreateRequest? body,
  });

  /// Accept or update friend request.
  ///
  /// Accepts a friend request or changes the type of a relationship.
  ///
  /// [userId] - The ID of the user.
  ///
  /// [body] - Name not received - field will be skipped.
  @PUT('/users/@me/relationships/{user_id}')
  Future<RelationshipResponse> acceptOrUpdateFriendRequest({
    @Path('user_id') required SnowflakeType userId,
    @Body() RelationshipTypePutRequest? body,
  });

  /// Remove relationship.
  ///
  /// Removes a friend, friend request or block.
  ///
  /// [userId] - The ID of the user.
  @DELETE('/users/@me/relationships/{user_id}')
  Future<void> removeRelationship({
    @Path('user_id') required SnowflakeType userId,
  });

  /// Update relationship nickname.
  ///
  /// Updates the nickname set on a relationship.
  ///
  /// [userId] - The ID of the user.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/users/@me/relationships/{user_id}')
  Future<RelationshipResponse> updateRelationshipNickname({
    @Path('user_id') required SnowflakeType userId,
    @Body() required RelationshipNicknameUpdateRequest body,
  });

  /// List saved messages.
  ///
  /// Lists the messages the current user has saved.
  ///
  /// [limit] - Maximum number of saved messages to return (1-100, default 25).
  ///
  /// [before] - Get saved messages before this message ID.
  @GET('/users/@me/saved-messages')
  Future<SavedMessageEntryListResponse> listSavedMessages({
    @Query('before') SnowflakeType? before,
    @Query('limit') String? limit = '25',
  });

  /// Save message.
  ///
  /// Saves a message for the current user.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/saved-messages')
  Future<void> saveMessage({@Body() required SaveMessageRequest body});

  /// Unsave message.
  ///
  /// Removes a message from the current user's saved messages.
  ///
  /// [messageId] - The ID of the message.
  @DELETE('/users/@me/saved-messages/{message_id}')
  Future<void> unsaveMessage({
    @Path('message_id') required SnowflakeType messageId,
  });

  /// Get current user settings.
  ///
  /// Returns the settings of the current user.
  @GET('/users/@me/settings')
  Future<UserSettingsResponse> getCurrentUserSettings();

  /// Update current user settings.
  ///
  /// Updates the settings of the current user.
  ///
  /// [body] - Name not received - field will be skipped.
  @PATCH('/users/@me/settings')
  Future<UserSettingsResponse> updateCurrentUserSettings({
    @Body() UserSettingsUpdateRequest? body,
  });

  /// Update voice activity sharing default and apply to all friends.
  ///
  /// Sets the default voice activity sharing and applies it to all friends.
  ///
  /// [body] - Name not received - field will be skipped.
  @PUT('/users/@me/settings/voice-activity-sharing')
  Future<UserPrivateResponse> updateVoiceActivitySharingDefault({
    @Body() required VoiceActivitySharingUpdateRequest body,
  });

  /// Disconnect single sign-on.
  ///
  /// Disconnects the instance SSO provider from the current account. Requires sudo mode.
  ///
  /// [body] - Name not received - field will be skipped.
  @DELETE('/users/@me/sso')
  Future<void> unlinkSso({@Body() SudoVerificationSchema? body});

  /// Start connecting SSO.
  ///
  /// Starts connecting the instance SSO provider to the current account. Requires sudo mode.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/sso/link/start')
  Future<SsoStartResponse> startSsoLink({@Body() SudoVerificationSchema? body});

  /// Send a code to confirm it is you.
  ///
  /// Emails a code to confirm the current user before a sensitive action.
  @POST('/users/@me/sudo/email-code')
  Future<SudoEmailCodeResponse> sendSudoEmailCode();

  /// List sudo multi-factor authentication methods.
  ///
  /// Lists the MFA methods available for sudo mode verification.
  @GET('/users/@me/sudo/mfa-methods')
  Future<SudoMfaMethodsResponse> listSudoMfaMethods();

  /// Get sudo WebAuthn authentication options.
  ///
  /// Returns the WebAuthn challenge for sudo mode verification.
  ///
  /// [rpId] - Relying party ID to use instead of the one picked from the Origin header. Only the instance relying party and the migration relying party are honoured, and only on the official instance. Any other value is ignored.
  @POST('/users/@me/sudo/webauthn/authentication-options')
  Future<WebAuthnChallengeResponse> getSudoWebauthnAuthenticationOptions({
    @Query('rp_id') String? rpId,
  });

  /// Accept updated terms of service.
  ///
  /// Records that the current user accepted the current terms of service.
  ///
  /// [body] - Name not received - field will be skipped.
  @POST('/users/@me/terms-acceptance')
  Future<UserPrivateResponse> acceptUpdatedTerms({
    @Body() EmptyBodyRequest? body,
  });

  /// Check username tag availability.
  ///
  /// Checks whether a username and tag combination is available.
  ///
  /// [username] - The username to check.
  ///
  /// [discriminator] - The discriminator to check.
  @GET('/users/check-tag')
  Future<UserTagCheckResponse> checkUsernameTagAvailability({
    @Query('username') required UsernameType username,
    @Query('discriminator') required DiscriminatorType discriminator,
  });

  /// Get user profile.
  ///
  /// Returns the profile of a user, optionally with mutual friends and guilds.
  ///
  /// [targetId] - The ID of the target user.
  ///
  /// [guildId] - Optional guild ID for guild-specific profile.
  ///
  /// [withMutualFriends] - Whether to include mutual friends.
  ///
  /// [withMutualGuilds] - Whether to include mutual guilds.
  @GET('/users/{target_id}/profile')
  Future<UserProfileFullResponse> getUserProfile({
    @Path('target_id') required SnowflakeType targetId,
    @Query('with_mutual_friends') String? withMutualFriends = 'false',
    @Query('with_mutual_guilds') String? withMutualGuilds = 'false',
    @Query('guild_id') SnowflakeType? guildId,
  });

  /// Get user by ID.
  ///
  /// Returns the public details of a user.
  ///
  /// [userId] - The ID of the user.
  @GET('/users/{user_id}')
  Future<UserPartialResponse> getUserById({
    @Path('user_id') required SnowflakeType userId,
  });
}
