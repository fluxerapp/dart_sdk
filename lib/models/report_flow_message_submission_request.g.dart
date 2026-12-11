// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_flow_message_submission_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportFlowMessageSubmissionRequest _$ReportFlowMessageSubmissionRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'ReportFlowMessageSubmissionRequest',
  json,
  ($checkedConvert) {
    final val = ReportFlowMessageSubmissionRequest(
      revisionHash: $checkedConvert('revision_hash', (v) => v as String? ?? ''),
      steps: $checkedConvert(
        'steps',
        (v) =>
            (v as List<dynamic>?)
                ?.map((e) => ReportFlowStep.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
      ),
      channelId: $checkedConvert(
        'channel_id',
        (v) => v as SnowflakeType? ?? '',
      ),
      messageId: $checkedConvert(
        'message_id',
        (v) => v as SnowflakeType? ?? '',
      ),
      locale: $checkedConvert('locale', (v) => v as String?),
      savedItemId: $checkedConvert('saved_item_id', (v) => v as SnowflakeType?),
    );
    return val;
  },
  fieldKeyMap: const {
    'revisionHash': 'revision_hash',
    'channelId': 'channel_id',
    'messageId': 'message_id',
    'savedItemId': 'saved_item_id',
  },
);

Map<String, dynamic> _$ReportFlowMessageSubmissionRequestToJson(
  ReportFlowMessageSubmissionRequest instance,
) => <String, dynamic>{
  'revision_hash': instance.revisionHash,
  'steps': instance.steps,
  'locale': ?instance.locale,
  'channel_id': instance.channelId,
  'message_id': instance.messageId,
  'saved_item_id': ?instance.savedItemId,
};
