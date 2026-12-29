import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

/// Result of converting a live [CameraImage] to contiguous NV21 bytes + ML Kit [InputImage].
class ConvertedCameraFrame {
  const ConvertedCameraFrame({
    required this.inputImage,
    required this.nv21Bytes,
    required this.width,
    required this.height,
    required this.rotationDegrees,
  });

  final InputImage inputImage;
  final Uint8List nv21Bytes;
  final int width;
  final int height;
  final int rotationDegrees;
}

/// Stride-aware Android/iOS camera frame converter for ML Kit Pose Detection
/// and pure-Dart HSV/YUV ball motion tracking.
///
/// Properly handles:
/// - Single-plane `nv21` directly
/// - 3-plane Android CameraX `yuv_420_888` respecting `bytesPerRow` and `bytesPerPixel`
///   strides, packing interleaved VU plane required by ML Kit `InputImageFormat.nv21`
/// - Exact `InputImageRotation` calculation from `sensorOrientation`, `deviceOrientation`,
///   and `lensDirection`
abstract final class CameraImageConverter {
  static const Map<DeviceOrientation, int> _orientationAngles = {
    DeviceOrientation.portraitUp: 0,
    DeviceOrientation.landscapeLeft: 90,
    DeviceOrientation.portraitDown: 180,
    DeviceOrientation.landscapeRight: 270,
  };

  /// Computes ML Kit [InputImageRotation] for Android & iOS cameras.
  static InputImageRotation computeRotation({
    required CameraDescription camera,
    required DeviceOrientation deviceOrientation,
  }) {
    final sensorOrientation = camera.sensorOrientation;
    final deviceDegrees = _orientationAngles[deviceOrientation] ?? 0;

    final int rotationCompensation;
    if (camera.lensDirection == CameraLensDirection.front) {
      rotationCompensation = (sensorOrientation + deviceDegrees) % 360;
    } else {
      rotationCompensation = (sensorOrientation - deviceDegrees + 360) % 360;
    }

    return InputImageRotationValue.fromRawValue(rotationCompensation) ??
        InputImageRotation.rotation0deg;
  }

  /// Converts a [CameraImage] into an ML Kit [InputImage] plus raw contiguous NV21 bytes.
  /// Returns `null` if the plane format is unsupported or empty.
  static ConvertedCameraFrame? toInputImage(
    CameraImage image,
    CameraDescription camera,
    DeviceOrientation deviceOrientation,
  ) {
    final width = image.width;
    final height = image.height;
    if (width <= 0 || height <= 0 || image.planes.isEmpty) {
      return null;
    }

    final rotation = computeRotation(
      camera: camera,
      deviceOrientation: deviceOrientation,
    );

    final format = InputImageFormatValue.fromRawValue(image.format.raw);
    Uint8List nv21;

    // Fast path: already contiguous single-plane NV21.
    if (format == InputImageFormat.nv21 && image.planes.length == 1) {
      nv21 = image.planes.first.bytes;
    } else if (image.planes.length == 3) {
      // Android CameraX YUV_420_888 -> contiguous NV21 (Y + interleaved V, U).
      nv21 = convertYuv420ToNv21(image);
    } else if (format == InputImageFormat.bgra8888 && image.planes.length == 1) {
      // iOS BGRA fallback: pass directly to ML Kit.
      final plane = image.planes.first;
      return ConvertedCameraFrame(
        inputImage: InputImage.fromBytes(
          bytes: plane.bytes,
          metadata: InputImageMetadata(
            size: Size(width.toDouble(), height.toDouble()),
            rotation: rotation,
            format: InputImageFormat.bgra8888,
            bytesPerRow: plane.bytesPerRow,
          ),
        ),
        nv21Bytes: Uint8List(0),
        width: width,
        height: height,
        rotationDegrees: rotation.rawValue,
      );
    } else {
      return null;
    }

    final inputImage = InputImage.fromBytes(
      bytes: nv21,
      metadata: InputImageMetadata(
        size: Size(width.toDouble(), height.toDouble()),
        rotation: rotation,
        format: InputImageFormat.nv21,
        bytesPerRow: width,
      ),
    );

    return ConvertedCameraFrame(
      inputImage: inputImage,
      nv21Bytes: nv21,
      width: width,
      height: height,
      rotationDegrees: rotation.rawValue,
    );
  }

  /// Stride-aware conversion of 3-plane `YUV_420_888` to tight NV21 (`Y` + interleaved `V, U`).
  static Uint8List convertYuv420ToNv21(CameraImage image) {
    final width = image.width;
    final height = image.height;
    final ySize = width * height;
    final uvWidth = width ~/ 2;
    final uvHeight = height ~/ 2;
    final nv21 = Uint8List(ySize + uvWidth * uvHeight * 2);

    final yPlane = image.planes[0];
    final uPlane = image.planes[1];
    final vPlane = image.planes[2];

    final yBytes = yPlane.bytes;
    final yRowStride = yPlane.bytesPerRow;
    final yPixelStride = yPlane.bytesPerPixel ?? 1;

    var outIndex = 0;
    for (var row = 0; row < height; row++) {
      final rowOffset = row * yRowStride;
      if (yPixelStride == 1 && rowOffset + width <= yBytes.length) {
        nv21.setRange(outIndex, outIndex + width, yBytes, rowOffset);
        outIndex += width;
      } else {
        for (var col = 0; col < width; col++) {
          final src = rowOffset + col * yPixelStride;
          nv21[outIndex++] = src < yBytes.length ? yBytes[src] : 0;
        }
      }
    }

    final uBytes = uPlane.bytes;
    final vBytes = vPlane.bytes;
    final uRowStride = uPlane.bytesPerRow;
    final vRowStride = vPlane.bytesPerRow;
    final uPixelStride = uPlane.bytesPerPixel ?? 1;
    final vPixelStride = vPlane.bytesPerPixel ?? 1;

    for (var row = 0; row < uvHeight; row++) {
      final uRowOffset = row * uRowStride;
      final vRowOffset = row * vRowStride;
      for (var col = 0; col < uvWidth; col++) {
        final vIdx = vRowOffset + col * vPixelStride;
        final uIdx = uRowOffset + col * uPixelStride;
        // NV21 requires V byte first, then U byte.
        nv21[outIndex++] = vIdx < vBytes.length ? vBytes[vIdx] : 128;
        nv21[outIndex++] = uIdx < uBytes.length ? uBytes[uIdx] : 128;
      }
    }

    return nv21;
  }
}
