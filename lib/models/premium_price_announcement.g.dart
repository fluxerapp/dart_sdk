// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premium_price_announcement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PremiumPriceAnnouncement _$PremiumPriceAnnouncementFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'PremiumPriceAnnouncement',
  json,
  ($checkedConvert) {
    final val = PremiumPriceAnnouncement(
      id: $checkedConvert('id', (v) => v as String? ?? ''),
      country: $checkedConvert('country', (v) => v as String? ?? ''),
      currency: $checkedConvert('currency', (v) => v as String? ?? ''),
      monthlyCeilingMinor: $checkedConvert(
        'monthly_ceiling_minor',
        (v) => (v as num?)?.toInt() ?? 0,
      ),
      yearlyCeilingMinor: $checkedConvert(
        'yearly_ceiling_minor',
        (v) => (v as num?)?.toInt() ?? 0,
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'monthlyCeilingMinor': 'monthly_ceiling_minor',
    'yearlyCeilingMinor': 'yearly_ceiling_minor',
  },
);

Map<String, dynamic> _$PremiumPriceAnnouncementToJson(
  PremiumPriceAnnouncement instance,
) => <String, dynamic>{
  'id': instance.id,
  'country': instance.country,
  'currency': instance.currency,
  'monthly_ceiling_minor': instance.monthlyCeilingMinor,
  'yearly_ceiling_minor': instance.yearlyCeilingMinor,
};
