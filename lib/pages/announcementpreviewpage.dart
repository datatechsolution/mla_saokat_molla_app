import 'package:flutter/material.dart';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:sarasari_saokat/models/announcementmodel.dart';


class EventPreviewPage extends StatefulWidget {
  final EventAnnouncementModel item;

  const EventPreviewPage({super.key, required this.item});

  @override
  State<EventPreviewPage> createState() => _EventPreviewPageState();
}

class _EventPreviewPageState extends State<EventPreviewPage> {
  YoutubePlayerController? _youtubeController;
  FlickManager? _flickManager;

  @override
  void initState() {
    super.initState();

    if (widget.item.mediaType == 'youtube' && widget.item.youtubeUrl != null) {
      final youtubeId = YoutubePlayer.convertUrlToId(widget.item.youtubeUrl!);
      if (youtubeId != null) {
        _youtubeController = YoutubePlayerController(
          initialVideoId: youtubeId,
          flags: const YoutubePlayerFlags(autoPlay: false),
        );
      }
    }

    if (widget.item.mediaType == 'video_file' && widget.item.mediaUrl != null) {
      _flickManager = FlickManager(
        videoPlayerController: VideoPlayerController.networkUrl(Uri.parse(widget.item.mediaUrl!)),
      );
    }
  }

  @override
  void dispose() {
    _youtubeController?.dispose();
    _flickManager?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget mediaWidget;
    print(widget.item.mediaUrl);

    if (widget.item.mediaType == 'youtube') {
      if (_youtubeController != null) {
        mediaWidget = YoutubePlayer(
          controller: _youtubeController!,
          showVideoProgressIndicator: true,
        );
      } else {
        mediaWidget = const Center(child: Text("Invalid or missing YouTube URL"));
      }
    } else if (widget.item.mediaType == 'video_file') {
      if (_flickManager != null) {
        mediaWidget = FlickVideoPlayer(flickManager: _flickManager!);
      } else {
        mediaWidget = const Center(child: Text("Video URL is missing"));
      }
    } else if (widget.item.mediaType == 'image' && widget.item.mediaUrl != null) {
      mediaWidget = ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.network(
          widget.item.mediaUrl!,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
        ),
      );
    } else {
      mediaWidget = const Center(child: Text("No valid media found"));
    }

    return Scaffold(
      appBar: AppBar(title: Text(widget.item.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: mediaWidget,
            ),
            const SizedBox(height: 16),
            Text(
              widget.item.caption,
              textAlign: TextAlign.start,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
