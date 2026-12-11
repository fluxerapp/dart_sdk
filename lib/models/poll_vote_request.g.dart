// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poll_vote_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PollVoteRequest _$PollVoteRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PollVoteRequest', json, ($checkedConvert) {
      final val = PollVoteRequest(
        answerIds: $checkedConvert(
          'answer_ids',
          (v) =>
              (v as List<dynamic>?)?.map((e) => (e as num).toInt()).toList() ??
              [],
        ),
      );
      return val;
    }, fieldKeyMap: const {'answerIds': 'answer_ids'});

Map<String, dynamic> _$PollVoteRequestToJson(PollVoteRequest instance) =>
    <String, dynamic>{'answer_ids': instance.answerIds};
