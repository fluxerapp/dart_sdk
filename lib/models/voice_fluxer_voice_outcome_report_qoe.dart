// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:json_annotation/json_annotation.dart';

part 'voice_fluxer_voice_outcome_report_qoe.g.dart';

/// How smooth the call was, with no content, identifiers or per-user levels
@JsonSerializable()
class VoiceFluxerVoiceOutcomeReportQoe {
  const VoiceFluxerVoiceOutcomeReportQoe({
    required this.mouthToEarP50Ms,
    required this.mouthToEarP95Ms,
    required this.concealmentRatio,
    required this.interruptionsPerMinute,
    required this.freezesPerMinute,
    required this.harmonicFps,
    required this.avOffsetP50Ms,
    required this.avOutOfSyncRatio,
  });

  factory VoiceFluxerVoiceOutcomeReportQoe.fromJson(
    Map<String, Object?> json,
  ) => _$VoiceFluxerVoiceOutcomeReportQoeFromJson(json);

  /// Median estimated mouth-to-ear delay of remote audio, in milliseconds
  @JsonKey(includeIfNull: true, name: 'mouth_to_ear_p50_ms')
  final num? mouthToEarP50Ms;

  /// 95th percentile estimated mouth-to-ear delay of remote audio, in milliseconds
  @JsonKey(includeIfNull: true, name: 'mouth_to_ear_p95_ms')
  final num? mouthToEarP95Ms;

  /// Concealed over played remote audio samples, silence excluded
  @JsonKey(includeIfNull: true, name: 'concealment_ratio')
  final num? concealmentRatio;

  /// Remote audio gaps of 150 ms or more per minute of played audio
  @JsonKey(includeIfNull: true, name: 'interruptions_per_minute')
  final num? interruptionsPerMinute;

  /// Remote video freezes per minute of rendered video
  @JsonKey(includeIfNull: true, name: 'freezes_per_minute')
  final num? freezesPerMinute;

  /// Harmonic frame rate of all rendered remote video
  @JsonKey(includeIfNull: true, name: 'harmonic_fps')
  final num? harmonicFps;

  /// Median audio and video offset of remote video, in milliseconds, positive when audio leads
  @JsonKey(includeIfNull: true, name: 'av_offset_p50_ms')
  final num? avOffsetP50Ms;

  /// Share of audio and video offset readings people would notice
  @JsonKey(includeIfNull: true, name: 'av_out_of_sync_ratio')
  final num? avOutOfSyncRatio;

  Map<String, Object?> toJson() =>
      _$VoiceFluxerVoiceOutcomeReportQoeToJson(this);
}
