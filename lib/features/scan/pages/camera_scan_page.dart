import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../services/camera_service.dart';
import '../../../services/tensorflow_service.dart';

class CameraScanPage extends StatefulWidget {
  const CameraScanPage({super.key});

  @override
  State<CameraScanPage> createState() => _CameraScanPageState();
}

class _CameraScanPageState extends State<CameraScanPage> {
  bool _isProcessing = false;
  String _status = 'Menyiapkan kamera...';
  String _detectedObject = '';
  double _confidence = 0.0;
  CameraController? _controller;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      setState(() {
        _status = 'Menginisialisasi kamera...';
      });

      bool cameraInitialized = await CameraService.initializeCamera();

      if (cameraInitialized && mounted) {
        _controller = CameraService.cameraController;
        setState(() {
          _status = 'Kamera siap - Arahkan ke objek';
          _detectedObject = 'Arahkan kamera ke ikan';
        });
      } else {
        setState(() {
          _status = 'Kamera tidak dapat diakses';
        });
      }
    } catch (e) {
      print('Camera initialization error: $e');
      if (mounted) {
        setState(() {
          _status = 'Error: Gagal mengakses kamera';
        });
      }
    }
  }

  Future<void> _captureAndAnalyze() async {
    if (_isProcessing) return;

    setState(() {
      _isProcessing = true;
      _status = 'Menganalisis gambar...';
      _detectedObject = 'Sedang menganalisis...';
    });

    try {
      var file = await CameraService.takePicture();
      if (file != null) {
        ScanResult? result = await TensorFlowService.runModelOnImage(file.path);

        if (result != null && mounted) {
          setState(() {
            _detectedObject = result.formattedLabel;
            _confidence = result.confidence * 100;
          });

          // Tunggu sebentar untuk menampilkan hasil sebelum navigasi
          await Future.delayed(const Duration(milliseconds: 1500));

          Navigator.pop(context, result);
          return;
        } else {
          _showError('Tidak ada objek terdeteksi');
        }
      } else {
        _showError('Gagal mengambil gambar');
      }
    } catch (e) {
      print('Error capturing image: $e');
      _showError('Gagal menganalisis gambar');
    } finally {
      if (mounted) {
        setState(() {
          _isProcessing = false;
          _status = 'Kamera siap - Arahkan ke objek';
        });
      }
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );

    if (mounted) {
      setState(() {
        _status = message;
        _detectedObject = 'Coba lagi';
      });
    }
  }

  @override
  void dispose() {
    CameraService.disposeCamera();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Scan dengan Kamera',
        showBackButton: true,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Column(
        children: [
          // Camera Preview - DIUBAH: Handle controller null
          Expanded(
            flex: 3,
            child: CameraService.isCameraInitialized && _controller != null
                ? LayoutBuilder(
                    builder: (context, constraints) {
                      return Stack(
                        children: [
                          // Camera Preview dengan aspect ratio yang benar
                          Center(
                            child: SizedBox(
                              width: constraints.maxWidth,
                              height: constraints.maxHeight,
                              child: FittedBox(
                                fit: BoxFit.cover,
                                child: SizedBox(
                                  width: _controller!.value.aspectRatio >
                                          constraints.maxWidth /
                                              constraints.maxHeight
                                      ? constraints.maxWidth
                                      : constraints.maxHeight *
                                          _controller!.value.aspectRatio,
                                  height: _controller!.value.aspectRatio >
                                          constraints.maxWidth /
                                              constraints.maxHeight
                                      ? constraints.maxWidth /
                                          _controller!.value.aspectRatio
                                      : constraints.maxHeight,
                                  child: CameraPreview(_controller!),
                                ),
                              ),
                            ),
                          ),

                          // Overlay untuk membantu fokus
                          Center(
                            child: Container(
                              width: constraints.maxWidth * 0.8,
                              height: constraints.maxHeight * 0.6,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.5),
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),

                          // Instruction text
                          Positioned(
                            top: 50,
                            left: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.6),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'Posisikan objek dalam bingkai',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  )
                : Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircularProgressIndicator(),
                        const SizedBox(height: 16),
                        Text(
                          _status,
                          style: const TextStyle(fontSize: 16),
                          textAlign: TextAlign.center,
                        ),
                        if (_status.contains('Error') ||
                            _status.contains('tidak dapat diakses'))
                          Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: ElevatedButton(
                              onPressed: _initializeCamera,
                              child: const Text('Coba Lagi'),
                            ),
                          ),
                      ],
                    ),
                  ),
          ),

          // Detection Results Panel
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            margin: const EdgeInsets.only(bottom: 130),
            color: Colors.black.withOpacity(0.8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Status
                Text(
                  _status,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 8),

                // Detection Result
                if (_detectedObject.isNotEmpty)
                  Column(
                    children: [
                      Text(
                        _detectedObject,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      if (_confidence > 0)
                        Column(
                          children: [
                            const SizedBox(height: 4),
                            Text(
                              'Akurasi: ${_confidence.toStringAsFixed(1)}%',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),

                            // Confidence bar
                            const SizedBox(height: 8),
                            Container(
                              height: 6,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.grey[800],
                                borderRadius: BorderRadius.circular(3),
                              ),
                              child: Stack(
                                children: [
                                  LayoutBuilder(
                                    builder: (context, constraints) {
                                      return Container(
                                        width: constraints.maxWidth *
                                            (_confidence / 100),
                                        decoration: BoxDecoration(
                                          color:
                                              _getConfidenceColor(_confidence),
                                          borderRadius:
                                              BorderRadius.circular(3),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: _isProcessing
          ? FloatingActionButton(
              onPressed: null,
              backgroundColor: Colors.grey,
              child: const CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 3,
              ),
            )
          : CameraService.isCameraInitialized && _controller != null
              ? FloatingActionButton(
                  onPressed: _captureAndAnalyze,
                  backgroundColor: Colors.blue,
                  child: const Icon(
                    Icons.camera_alt,
                    color: Colors.white,
                    size: 30,
                  ),
                )
              : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Color _getConfidenceColor(double confidence) {
    if (confidence >= 90) return Colors.green;
    if (confidence >= 60) return const Color.fromARGB(255, 255, 255, 5);
    return Colors.red;
  }
}
