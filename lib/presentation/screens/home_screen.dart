import 'dart:io';
import 'package:sticks_whats_maker_video/core/services/video_picker_service.dart';
import 'package:sticks_whats_maker_video/presentation/screens/editor_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final videoPickerService = VideoPickerService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gerador de Figurinhas Animadas'),
        centerTitle: true,
      ),
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.video_library),
          label: const Text('Selecionar Vídeo da Galeria'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            textStyle: const TextStyle(fontSize: 18),
          ),
          onPressed: () async {
            final videoFile = await videoPickerService.pickVideoFromGallery(context);

            if (videoFile != null && context.mounted) {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => EditorScreen(videoFile: videoFile),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}