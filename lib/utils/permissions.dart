import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart'; // Add 'device_info_plus' to pubspec

class Permissions {
  static Future<bool> requestStoragePermission() async {
    PermissionStatus status;
    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      if (androidInfo.version.sdkInt <= 32) {
        status = await Permission.storage.request();
      } else {
        status = await Permission.videos.request();
      }
    } else {
      // iOS
      status = await Permission.storage.request();
    }

    return status.isGranted;
  }
}

// ATENÇÃO: Adicione 'device_info_plus' ao seu pubspec.yaml para este código funcionar!
// dependencies:
//  device_info_plus: ^9.1.2