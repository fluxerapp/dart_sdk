// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'complete_multipart_attachment_upload_item.dart';

part 'abort_multipart_attachment_upload_request.g.dart';

@JsonSerializable()
class AbortMultipartAttachmentUploadRequest {
  const AbortMultipartAttachmentUploadRequest({required this.uploads});

  factory AbortMultipartAttachmentUploadRequest.fromJson(
    Map<String, Object?> json,
  ) => _$AbortMultipartAttachmentUploadRequestFromJson(json);

  /// Multipart uploads to abort
  @JsonKey(defaultValue: <CompleteMultipartAttachmentUploadItem>[])
  final List<CompleteMultipartAttachmentUploadItem> uploads;

  Map<String, Object?> toJson() =>
      _$AbortMultipartAttachmentUploadRequestToJson(this);
}
