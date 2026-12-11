// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

import 'user_partial_response.dart';

part 'poll_answer_voters_response.g.dart';

@JsonSerializable()
class PollAnswerVotersResponse {
  const PollAnswerVotersResponse({required this.users});

  factory PollAnswerVotersResponse.fromJson(Map<String, Object?> json) =>
      _$PollAnswerVotersResponseFromJson(json);

  /// Users who voted for the answer, ordered by user ID
  @JsonKey(defaultValue: <UserPartialResponse>[])
  final List<UserPartialResponse> users;

  Map<String, Object?> toJson() => _$PollAnswerVotersResponseToJson(this);
}
