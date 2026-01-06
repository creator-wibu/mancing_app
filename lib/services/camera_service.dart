import 'dart:async';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';

class CameraService {
  static CameraController? _cameraController;
  static bool _isCameraInitialized = false;
  static List<CameraDescription>? _cameras;

  static CameraController? get cameraController => _cameraController;
  static bool get isCameraInitialized => _isCameraInitialized;

  // Initialize camera
  static Future<bool> initializeCamera() async {
    try {
      print('Meminta izin kamera...');

      // Request camera permission
      var status = await Permission.camera.status;
      if (!status.isGranted) {
        status = await Permission.camera.request();
        if (!status.isGranted) {
          print('Izin kamera ditolak');
          return false;
        }
      }

      print('Mendapatkan daftar kamera...');
      // Get available cameras
      _cameras = await availableCameras();
      if (_cameras == null || _cameras!.isEmpty) {
        print('Tidak ada kamera yang tersedia');
        return false;
      }

      print('${_cameras!.length} kamera ditemukan');

      // Use back camera
      final backCamera = _cameras!.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.back,
        orElse: () => _cameras!.first,
      );

      print('Menginisialisasi kamera...');
      _cameraController = CameraController(
        backCamera,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await _cameraController!.initialize();
      _isCameraInitialized = true;

      print('Kamera berhasil diinisialisasi');
      return true;
    } catch (e) {
      print('Error initializing camera: $e');
      _isCameraInitialized = false;
      return false;
    }
  }

  // Take picture
  static Future<XFile?> takePicture() async {
    if (!_isCameraInitialized || _cameraController == null) {
      print('Camera not initialized');
      return null;
    }

    try {
      if (!_cameraController!.value.isInitialized) {
        print('Camera controller not initialized');
        return null;
      }

      if (_cameraController!.value.isTakingPicture) {
        print('Already taking picture');
        return null;
      }

      print('Taking picture...');
      final XFile file = await _cameraController!.takePicture();
      print('Picture taken: ${file.path}');
      return file;
    } catch (e) {
      print('Error taking picture: $e');
      return null;
    }
  }

  // Dispose camera
  static Future<void> disposeCamera() async {
    await _cameraController?.dispose();
    _isCameraInitialized = false;
    _cameraController = null;
    print('Camera disposed');
  }
}
