import 'dart:io';
import 'package:sticks_whats_maker_video/core/services/sticker_service.dart';
import 'package:sticks_whats_maker_video/core/services/video_processing_service.dart';
import 'package:sticks_whats_maker_video/presentation/widgets/loading_overlay.dart';
import 'package:flutter/material.dart';
import 'package:video_trimmer/video_trimmer.dart';

class EditorScreen extends StatefulWidget {
  final File videoFile;
  const EditorScreen({super.key, required this.videoFile});

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  final Trimmer _trimmer = Trimmer();
  double _startValue = 0.0;
  double _endValue = 0.0;
  bool _isPlaying = false;
  bool _isLoading = false;

  final _videoProcessingService = VideoProcessingService();
  final _stickerService = StickerService();

  @override
  void initState() {
    super.initState();
    _loadVideo();
  }

  void _loadVideo() {
    _trimmer.loadVideo(videoFile: widget.videoFile);
  }

  Future<void> _createAndShareSticker() async {
    final duration = _endValue - _startValue;
    if (duration > 3000) { // WhatsApp permite no máximo 3 segundos (3000 ms)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('O vídeo deve ter no máximo 3 segundos!')),
      );
      return;
    }

    setState(() => _isLoading = true);

    final String? outputPath = await _videoProcessingService.processVideo(
      filePath: widget.videoFile.path,
      start: _startValue / 1000, // converte de ms para segundos
      duration: duration / 1000, // converte de ms para segundos
    );

    if (outputPath != null) {
      await _stickerService.addStickerToWhatsApp(outputPath);
    } else {
      if(context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Falha ao criar a figurinha.')),
        );
      }
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cortar Vídeo'),
        actions: [
          IconButton(
            icon: const Icon(Icons.check, size: 28),
            onPressed: _isLoading ? null : _createAndShareSticker,
          )
        ],
      ),
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Selecione um trecho de até 3 segundos", style: Theme.of(context).textTheme.bodyLarge),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: VideoViewer(trimmer: _trimmer),
                  ),
                ),
                TrimViewer(
                  trimmer: _trimmer,
                  viewerHeight: 50.0,
                  viewerWidth: MediaQuery.of(context).size.width,
                  maxVideoLength: const Duration(seconds: 15), // Limite visual no trimmer
                  onChangeStart: (value) => setState(() => _startValue = value),
                  onChangeEnd: (value) => setState(() => _endValue = value),
                  onChangePlaybackState: (value) => setState(() => _isPlaying = value),
                ),
                TextButton(
                  child: _isPlaying
                      ? const Icon(Icons.pause, size: 80.0, color: Colors.white)
                      : const Icon(Icons.play_arrow, size: 80.0, color: Colors.white),
                  onPressed: () async {
                    bool playbackState = await _trimmer.videoPlaybackControl(
                      startValue: _startValue,
                      endValue: _endValue,
                    );
                    setState(() => _isPlaying = playbackState);
                  },
                )
              ],
            ),
          ),
          if (_isLoading)
            const LoadingOverlay(message: 'Criando sua figurinha...'),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _trimmer.dispose();
    super.dispose();
  }
}