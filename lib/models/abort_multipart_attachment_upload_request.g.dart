// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abort_multipart_attachment_upload_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AbortMultipartAttachmentUploadRequest
_$AbortMultipartAttachmentUploadRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AbortMultipartAttachmentUploadRequest', json, (
      $checkedConvert,
    ) {
      final val = AbortMultipartAttachmentUploadRequest(
        uploads: $checkedConvert(
          'uploads',
          (v) =>
              (v as List<dynamic>?)
                  ?.map(
                    (e) => CompleteMultipartAttachmentUploadItem.fromJson(
                      e as Map<String, dynamic>,
                    ),
                  )
                  .toList() ??
              [],
        ),
      );
      return val;
    });

Map<String, dynamic> _$AbortMultipartAttachmentUploadRequestToJson(
  AbortMultipartAttachmentUploadRequest instance,
) => <String, dynamic>{'uploads': instance.uploads};
