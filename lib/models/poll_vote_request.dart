// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'int32_type.dart';

part 'poll_vote_request.g.dart';

@JsonSerializable()
class PollVoteRequest {
  const PollVoteRequest({required this.answerIds});

  factory PollVoteRequest.fromJson(Map<String, Object?> json) =>
      _$PollVoteRequestFromJson(json);

  /// The answers to vote for. An empty list removes your votes
  @JsonKey(name: 'answer_ids', defaultValue: <int>[])
  final List<Int32Type> answerIds;

  Map<String, Object?> toJson() => _$PollVoteRequestToJson(this);
}
