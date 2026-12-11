// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorites_state_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FavoritesStateResponse _$FavoritesStateResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('FavoritesStateResponse', json, ($checkedConvert) {
  final val = FavoritesStateResponse(
    version: $checkedConvert('version', (v) => v as SnowflakeStringType? ?? ''),
    mode: $checkedConvert(
      'mode',
      (v) => v == null
          ? FavoritesMode.$unknown
          : FavoritesMode.fromJson(v as String),
    ),
    total: $checkedConvert('total', (v) => (v as num?)?.toInt() ?? 0),
    ramLimit: $checkedConvert('ram_limit', (v) => (v as num?)?.toInt() ?? 0),
    ready: $checkedConvert('ready', (v) => v as bool? ?? false),
  );
  return val;
}, fieldKeyMap: const {'ramLimit': 'ram_limit'});

Map<String, dynamic> _$FavoritesStateResponseToJson(
  FavoritesStateResponse instance,
) => <String, dynamic>{
  'version': instance.version,
  'mode': instance.mode,
  'total': instance.total,
  'ram_limit': instance.ramLimit,
  'ready': instance.ready,
};
