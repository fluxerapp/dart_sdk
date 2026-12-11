// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poll_answer_voters_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PollAnswerVotersResponse _$PollAnswerVotersResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PollAnswerVotersResponse', json, ($checkedConvert) {
  final val = PollAnswerVotersResponse(
    users: $checkedConvert(
      'users',
      (v) =>
          (v as List<dynamic>?)
              ?.map(
                (e) => UserPartialResponse.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
    ),
  );
  return val;
});

Map<String, dynamic> _$PollAnswerVotersResponseToJson(
  PollAnswerVotersResponse instance,
) => <String, dynamic>{'users': instance.users};
