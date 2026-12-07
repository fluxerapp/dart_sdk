// SPDX-License-Identifier: AGPL-3.0-or-later

import {
	ALL_PERMISSIONS,
	DEFAULT_PERMISSIONS,
	ElevatedPermissions,
	MessageAttachmentFlags,
	MessageFlags,
	Permissions,
	SENDABLE_MESSAGE_FLAGS,
} from '@fluxer/constants/src/ChannelConstants';
import {
	GatewayErrorCodes,
	GatewayIdentifyFlags,
	GatewayOpcodes,
	LARGE_GUILD_THRESHOLD,
	MEMBER_LIST_RANGE_MAX_END,
	MEMBER_LIST_RANGE_MAX_SPAN,
	MEMBER_LIST_RANGE_PAGE_SIZE,
	MEMBER_LIST_RANGE_WINDOW_OVERSCAN_PAGES,
} from '@fluxer/constants/src/GatewayConstants';
import {LIMIT_KEY_SCOPES, LIMIT_KEYS} from '@fluxer/constants/src/LimitConfigMetadata';
import {
	DEFAULT_THREAD_PERMISSIONS,
	THREAD_PERMISSIONS,
	ThreadPermissionFlags,
} from '@fluxer/constants/src/ThreadPermissionUtils';
import {GuildFolderFlags, PublicUserFlags, UserFlags} from '@fluxer/constants/src/UserConstants';

const constants = {
	permissions: {
		bits: Permissions,
		all: ALL_PERMISSIONS,
		defaults: DEFAULT_PERMISSIONS,
		elevated: ElevatedPermissions,
	},
	threadPermissions: {
		bits: ThreadPermissionFlags,
		all: THREAD_PERMISSIONS,
		defaults: DEFAULT_THREAD_PERMISSIONS,
	},
	messageFlags: {
		bits: MessageFlags,
		sendable: SENDABLE_MESSAGE_FLAGS,
	},
	messageAttachmentFlags: {
		bits: MessageAttachmentFlags,
	},
	userFlags: {
		bits: UserFlags,
	},
	publicUserFlags: {
		bits: PublicUserFlags,
	},
	guildFolderFlags: {
		bits: GuildFolderFlags,
	},
	gatewayOpcodes: GatewayOpcodes,
	gatewayIdentifyFlags: {
		bits: GatewayIdentifyFlags,
	},
	gatewayErrorCodes: GatewayErrorCodes,
	gateway: {
		LARGE_GUILD_THRESHOLD,
		MEMBER_LIST_RANGE_MAX_END,
		MEMBER_LIST_RANGE_MAX_SPAN,
		MEMBER_LIST_RANGE_PAGE_SIZE,
		MEMBER_LIST_RANGE_WINDOW_OVERSCAN_PAGES,
	},
	limitKeys: {
		keys: LIMIT_KEYS,
		scopes: LIMIT_KEY_SCOPES,
	},
};

process.stdout.write(
	`${JSON.stringify(constants, (_key, value) => (typeof value === 'bigint' ? value.toString() : value), '\t')}\n`,
);
