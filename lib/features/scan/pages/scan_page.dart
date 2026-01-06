import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../services/tensorflow_service.dart';
import '../../../services/camera_service.dart';
import 'camera_scan_page.dart';
import '../../collection/pages/collection_detail_page.dart';
import '../../collection/models/collection_model.dart';

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});

  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  bool _isLoading = false;
  final ImagePicker _imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _initializeModel();
  }

  Future<void> _initializeModel() async {
    if (!TensorFlowService.isModelLoaded) {
      setState(() {
        _isLoading = true;
      });

      try {
        await TensorFlowService.initializeModel();
      } catch (e) {
        print('Error initializing model: $e');
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  // Opsi 1: Scan dengan Camera
  Future<void> _scanWithCamera() async {
    setState(() {
      _isLoading = true;
    });

    try {
      bool cameraAvailable = await CameraService.initializeCamera();

      if (cameraAvailable && mounted) {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const CameraScanPage(),
          ),
        );

        if (result != null && mounted) {
          _handleScanResult(result);
        }
      } else {
        _showErrorDialog('Kamera tidak dapat diakses',
            'Pastikan Anda memberikan izin kamera atau gunakan opsi upload gambar.');
      }
    } catch (e) {
      print('Camera scan error: $e');
      _showErrorDialog('Gagal mengakses kamera',
          'Silakan gunakan opsi upload gambar atau coba lagi.');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  // Opsi 2: Upload Gambar dari Gallery
  Future<void> _uploadAndScanImage() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1200,
        maxHeight: 1200,
        imageQuality: 80,
      );

      if (image != null && mounted) {
        setState(() {
          _isLoading = true;
        });

        ScanResult? result =
            await TensorFlowService.runModelOnImage(image.path);

        if (mounted) {
          setState(() {
            _isLoading = false;
          });

          if (result != null) {
            _handleScanResult(result);
          } else {
            _showErrorDialog('Tidak ada objek terdeteksi',
                'Coba gambar dengan pencahayaan yang lebih baik atau objek yang lebih jelas.');
          }
        }
      }
    } catch (e) {
      print('Image upload error: $e');
      _showErrorDialog('Gagal memuat gambar',
          'Pastikan Anda memberikan izin akses storage atau coba gambar lain.');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  // Handle scan result - langsung navigasi ke collection detail jika ditemukan
  void _handleScanResult(ScanResult result) {
    if (result.hasCollection) {
      // Langsung navigasi ke halaman detail collection
      _navigateToCollectionDetail(result.collection!);
    } else {
      // Tampilkan dialog hasil scan biasa
      _showScanResultDialog(result);
    }
  }

  // Navigasi langsung ke collection detail
  void _navigateToCollectionDetail(CollectionItem collection) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CollectionDetailPage(collectionId: collection.id),
      ),
    );
  }

  // Tampilkan dialog hasil scan (jika collection tidak ditemukan)
  void _showScanResultDialog(ScanResult result) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 24),
            SizedBox(width: 8),
            Text('Hasil Identifikasi'),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: _getConfidenceColor(result.confidence * 100),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '${(result.confidence * 100).toStringAsFixed(0)}%',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            result.formattedLabel,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.blue[800],
                            ),
                          ),
                          Text(
                            'Tingkat akurasi: ${(result.confidence * 100).toStringAsFixed(1)}%',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Detail koleksi untuk Jenis Ikan ini belum tersedia.',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Scan Lagi'),
          ),
        ],
      ),
    );
  }

  Color _getConfidenceColor(double confidence) {
    if (confidence >= 80) return Colors.green;
    if (confidence >= 60) return Colors.orange;
    return Colors.red;
  }

  void _showErrorDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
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
        title: 'Scan Ikan',
        showBackButton: true,
        onBackPressed: () {
          Navigator.of(context).pop();
        },
      ),
      body: _isLoading ? _buildLoadingScreen() : _buildMainMenu(),
    );
  }

  Widget _buildLoadingScreen() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text(
            'Memproses...',
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildMainMenu() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.water,
            size: 80,
            color: Colors.blue,
          ),
          const SizedBox(height: 16),
          const Text(
            'Pilih Metode Scan',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Scan hasil tangkapan anda menggunakan kamera atau upload gambar',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 40),

          _buildOptionCard(
            icon: Icons.camera_alt,
            title: 'Scan dengan Kamera',
            subtitle: 'Gunakan kamera untuk scan objek secara real-time',
            color: Colors.blue,
            onTap: _scanWithCamera,
          ),
          const SizedBox(height: 20),

          _buildOptionCard(
            icon: Icons.photo_library,
            title: 'Upload Gambar',
            subtitle: 'Pilih gambar dari galeri perangkat Anda',
            color: Colors.green,
            onTap: _uploadAndScanImage,
          ),

          const SizedBox(height: 30),

          // Info tambahan
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue[100]!),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info,
                  color: Colors.blue[700],
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Objek yang dapat diidentifikasi:\nIkan Mas, Bawal, Nila, Mujair, Patin, Gurame ',
                    style: TextStyle(
                      color: Colors.blue[800],
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 32,
                  color: color,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey[400],
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
