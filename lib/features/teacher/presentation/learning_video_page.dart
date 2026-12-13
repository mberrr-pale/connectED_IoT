import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

import '../../../l10n/app_localizations.dart';

class LearningVideoPage extends StatefulWidget {
  final int meetingNumber;

  const LearningVideoPage({super.key, required this.meetingNumber});

  @override
  State<LearningVideoPage> createState() => _LearningVideoPageState();
}

class _LearningVideoPageState extends State<LearningVideoPage> {
  late final String _videoTitle;
  late final String _videoTitleEn;
  late final String _videoId;
  late final YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();

    final video = _getVideoData(widget.meetingNumber);

    _videoTitle = video.title;
    _videoTitleEn = video.titleEn;
    _videoId = video.videoId;

    _controller = YoutubePlayerController.fromVideoId(
      videoId: _videoId,
      autoPlay: false,
      params: const YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: true,
        strictRelatedVideos: true,
        interfaceLanguage: 'id',
        captionLanguage: 'id',
        loop: false,
      ),
    );
  }

  ({String title, String titleEn, String videoId}) _getVideoData(
    int meetingNumber,
  ) {
    return switch (meetingNumber) {
      1 => (
        title: 'Apa itu teknologi IoT? | TIAnimate',
        titleEn: 'What Is IoT Technology? | TIAnimate',
        videoId: 'n-f8B76Hozk',
      ),
      2 => (
        title: 'What is MQTT and How It Works',
        titleEn: 'What Is MQTT and How It Works',
        videoId: 'EIxdz-2rhLs',
      ),
      3 => (
        title: 'What Is Arduino Cloud?',
        titleEn: 'What Is Arduino Cloud?',
        videoId: '27S-XI_zHQc',
      ),
      4 => (
        title: 'IoT Sederhana: Dari Sensor ke Dashboard',
        titleEn: 'Simple IoT: From Sensor to Dashboard',
        videoId: '_Yfehz8Yh6s',
      ),
      _ => (
        title: 'Video belum tersedia',
        titleEn: 'Video unavailable',
        videoId: 'n-f8B76Hozk',
      ),
    };
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isEnglish = Localizations.localeOf(context).languageCode == 'en';

    final isVideoAvailable =
        widget.meetingNumber >= 1 && widget.meetingNumber <= 4;

    final videoTitle = isEnglish ? _videoTitleEn : _videoTitle;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.learningVideoMeetingTitle(widget.meetingNumber)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            isVideoAvailable ? videoTitle : l10n.learningVideoUnavailable,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.learningVideoSubtitle(widget.meetingNumber),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          YoutubePlayer(controller: _controller, aspectRatio: 16 / 9),
        ],
      ),
    );
  }
}
