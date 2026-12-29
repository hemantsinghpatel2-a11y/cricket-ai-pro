import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:video_player/video_player.dart';

/// Persists real recorded `.mp4` videos and gallery-imported videos into app
/// storage and reads their real duration via `VideoPlayerController`.
abstract final class VideoStorageService {
  static final ImagePicker _picker = ImagePicker();

  static Future<Directory> _recordingsDir() async {
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(docs.path, 'recordings'));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  /// Copies a recorded or picked video into persistent app storage and returns its path.
  static Future<String> persistVideoFile(String sourcePath, {String prefix = 'clip'}) async {
    final dir = await _recordingsDir();
    final ext = p.extension(sourcePath).isEmpty ? '.mp4' : p.extension(sourcePath);
    final fileName = '${prefix}_${DateTime.now().millisecondsSinceEpoch}$ext';
    final destPath = p.join(dir.path, fileName);
    await File(sourcePath).copy(destPath);
    return destPath;
  }

  /// Opens the phone's real Gallery video picker (`image_picker`).
  static Future<String?> pickVideoFromGallery() async {
    try {
      final XFile? picked = await _picker.pickVideo(source: ImageSource.gallery);
      if (picked == null) return null;
      return await persistVideoFile(picked.path, prefix: 'gallery');
    } catch (e) {
      debugPrint('[VideoStorageService] Gallery pick error: $e');
      return null;
    }
  }

  /// Reads the real video duration in milliseconds using `VideoPlayerController`.
  static Future<int> readVideoDurationMs(String filePath) async {
    VideoPlayerController? ctrl;
    try {
      ctrl = VideoPlayerController.file(File(filePath));
      await ctrl.initialize();
      return ctrl.value.duration.inMilliseconds;
    } catch (e) {
      debugPrint('[VideoStorageService] Duration read fallback: $e');
      return 0;
    } finally {
      await ctrl?.dispose();
    }
  }
}
