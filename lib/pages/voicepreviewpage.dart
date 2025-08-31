import 'package:flutter/material.dart';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:sarasari_saokat/models/voiceofpeoplemodel.dart';
import 'package:video_player/video_player.dart';

class VoicePreviewPage extends StatefulWidget {
  final VoiceOfPeopleModel item;

  const VoicePreviewPage({super.key, required this.item});

  @override
  State<VoicePreviewPage> createState() => _VoicePreviewPageState();
}

class _VoicePreviewPageState extends State<VoicePreviewPage> {
  FlickManager? flickManager;

  @override
  void initState() {
    super.initState();
    if (widget.item.mediaType == 'video') {
      flickManager = FlickManager(
        videoPlayerController: VideoPlayerController.networkUrl(
          Uri.parse(widget.item.mediaUrl),
        ),
      );
    }
  }

  @override
  void dispose() {
    flickManager?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isVideo = widget.item.mediaType == 'video';

    return Scaffold(
      appBar: AppBar(title: const Text("Voice Details")),
      body: Padding(
        padding: const EdgeInsets.all(0),
        child: Column(
          children: [
            Expanded(
              child: isVideo
                  ? flickManager != null
                      ? FlickVideoPlayer(flickManager: flickManager!)
                      : const Center(child: CircularProgressIndicator())
                  : Image.network(widget.item.mediaUrl),
            ),
            const SizedBox(height: 12),
            Text(
              widget.item.caption,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
