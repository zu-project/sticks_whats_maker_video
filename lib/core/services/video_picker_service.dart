import 'dart:io';
import 'package:sticks_whats_maker_video/utils/permissions.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class VideoPickerService {
  final ImagePicker _picker = ImagePicker();

  Future<File?> pickVideoFromGallery(BuildContext context) async {
    // Primeiro, pedimos permissão
    final hasPermission = await Permissions.requestStoragePermission();
    if (!hasPermission) {
      if(context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Permissão de acesso à galeria negada.')),
        );
      }
      return null;
    }

    // Se temos permissão, abrimos a galeria
    final XFile? video = await _picker.pickVideo(source: ImageSource.gallery);
    if (video != null) {
      return File(video.path);
    }
    return null;
  }
}