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
  late final String _videoId;
  late final YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();

    final video = _getVideoData(widget.meetingNumber);

    _videoTitle = video.title;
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

  ({String title, String videoId}) _getVideoData(int meetingNumber) {
    return switch (meetingNumber) {
      1 => (
        title: 'Apa itu teknologi IoT? | TIAnimate',
        videoId: 'n-f8B76Hozk',
      ),
      2 => (title: 'What is MQTT and How It Works', videoId: 'EIxdz-2rhLs'),
      3 => (title: 'What Is Arduino Cloud?', videoId: '27S-XI_zHQc'),
      4 => (
        title: 'IoT Sederhana: Dari Sensor ke Dashboard',
        videoId: '_Yfehz8Yh6s',
      ),
      _ => (
        title: AppLocalizations.of(context)!.learningVideoUnavailable,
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

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.learningVideoMeetingTitle(widget.meetingNumber)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            _videoTitle,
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

          const SizedBox(height: 20),

          YoutubeValueBuilder(
            controller: _controller,
            builder: (context, value) {
              final isFinished = value.playerState == PlayerState.ended;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    isFinished
                        ? l10n.learningVideoFinished
                        : l10n.learningVideoWatchReminder,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isFinished ? Colors.green : Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: isFinished
                        ? () => Navigator.pop(context, true)
                        : null,
                    icon: const Icon(Icons.arrow_forward_rounded),
                    label: Text(l10n.continueToPostTest),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
