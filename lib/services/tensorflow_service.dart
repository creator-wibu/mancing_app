import 'dart:io';
import 'dart:typed_data';
import 'dart:async';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';
import '../features/collection/models/collection_model.dart';

class TensorFlowService {
  static Interpreter? _interpreter;
  static bool isModelLoaded = false;
  static List<String> labels = [];

  // Model configuration - SESUAI TRAINING IKAN
  static const int inputSize = 224; // MobileNetV2 input size
  static const double confidenceThreshold = 0.6;
  static const String modelPath = 'assets/models/mancingterbarumodel.tflite';
  static const String labelsPath = 'assets/models/mancinglabel_terbaru.txt';

  // Class names untuk ikan - DIPERBARUI untuk klasifikasi ikan
  static const List<String> trainingClassNames = [
    'bawal',
    'gurame',
    'mas',
    'mujaer',
    'nila',
    'patin',
    'unknown',
// Index 6
  ];

  // Initialize TensorFlow Lite model
  static Future<String?> initializeModel() async {
    try {
      print('🔄 Memulai load model TensorFlow Lite untuk klasifikasi ikan...');

      final options = InterpreterOptions()..threads = 4;

      try {
        _interpreter = await Interpreter.fromAsset(modelPath, options: options);
        print('✅ Model TensorFlow Lite berhasil di-load');
      } catch (e) {
        print('⚠️ Error dengan options, trying basic loading...');
        _interpreter = await Interpreter.fromAsset(modelPath);
      }

      _printModelInfo();
      await _loadLabels();

      // VALIDASI: Pastikan urutan class sama dengan training
      _validateClassOrder();

      isModelLoaded = true;
      print('🎉 Model siap digunakan dengan ${labels.length} jenis ikan');
      return 'success';
    } catch (e) {
      print('❌ Error loading TensorFlow model: $e');
      return _initializeSimulationModel();
    }
  }

  // VALIDASI URUTAN CLASS - KRITIS!
  static void _validateClassOrder() {
    if (labels.length != trainingClassNames.length) {
      print(
          '⚠️ WARNING: Jumlah class tidak match! Training: ${trainingClassNames.length}, Current: ${labels.length}');
    }

    for (int i = 0; i < labels.length && i < trainingClassNames.length; i++) {
      if (labels[i] != trainingClassNames[i]) {
        print('⚠️ WARNING: Class order mismatch at index $i');
        print('   Training: ${trainingClassNames[i]}');
        print('   Current: ${labels[i]}');
      }
    }

    // Force menggunakan urutan training
    labels = List.from(trainingClassNames);
    print('✅ Menggunakan urutan class dari training ikan');
  }

  static void _printModelInfo() {
    if (_interpreter == null) return;

    try {
      var inputTensors = _interpreter!.getInputTensors();
      var outputTensors = _interpreter!.getOutputTensors();

      print(
          '📊 MODEL INFO - Input: ${inputTensors.first.shape}, Output: ${outputTensors.first.shape}');

      // Print input type untuk debugging
      print('📋 Input tensor type: ${inputTensors.first.type}');
      print('📋 Output tensor type: ${outputTensors.first.type}');
    } catch (e) {
      print('⚠️ Cannot get model info: $e');
    }
  }

  static Future<String?> _initializeSimulationModel() async {
    print('🔄 Menggunakan mode simulasi untuk klasifikasi ikan...');
    await _loadLabels();
    isModelLoaded = true;
    return 'simulation';
  }

  static Future<void> _loadLabels() async {
    try {
      String labelString = await rootBundle.loadString(labelsPath);
      labels = labelString.split('\n');
      labels = labels.where((label) => label.trim().isNotEmpty).toList();
      print('✅ Labels loaded: ${labels.length} jenis ikan');
      print('📝 Labels order: $labels');
    } catch (e) {
      print('❌ Error loading labels: $e');
      // Fallback ke urutan training
      labels = List.from(trainingClassNames);
    }
  }

  // MAIN METHOD - Run model on image dengan PREPROCESSING YANG BENAR
  static Future<ScanResult?> runModelOnImage(String imagePath) async {
    if (!isModelLoaded) {
      await initializeModel();
    }

    if (_interpreter == null) {
      print('⚠️ Using simulation mode untuk klasifikasi ikan');
      return _runSimulationAnalysis(imagePath);
    }

    try {
      print('📷 Memproses gambar ikan: ${imagePath.split('/').last}');

      File imageFile = File(imagePath);
      if (!await imageFile.exists()) {
        print('❌ File gambar tidak ditemukan');
        return _getFallbackResult();
      }

      List<int> imageBytes = await imageFile.readAsBytes();
      img.Image? image = img.decodeImage(Uint8List.fromList(imageBytes));

      if (image == null) {
        print('❌ Gagal mendecode gambar');
        return _getFallbackResult();
      }

      print('🖼️ Gambar decoded: ${image.width}x${image.height}');

      // TEST SEMUA PREPROCESSING VARIANT DAN PILIH YANG TERBAIK
      var results = await _testAndSelectBestPreprocessing(image, imagePath);

      if (results.isNotEmpty) {
        // Ambil result dengan confidence tertinggi
        var bestResult = results.entries
            .reduce((a, b) => a.value.confidence > b.value.confidence ? a : b);

        print(
            '🎯 BEST RESULT: ${bestResult.key} - ${bestResult.value.formattedLabel} '
            '(${(bestResult.value.confidence * 100).toStringAsFixed(1)}%)');

        return bestResult.value;
      }

      return _getFallbackResult();
    } catch (e) {
      print('❌ Error running TensorFlow model: $e');
      return _runSimulationAnalysis(imagePath);
    }
  }

  // TEST DAN PILIH PREPROCESSING TERBAIK - DIPERBARUI untuk klasifikasi ikan
  static Future<Map<String, ScanResult>> _testAndSelectBestPreprocessing(
      img.Image image, String imagePath) async {
    Map<String, ScanResult> results = {};

    // Test berbagai preprocessing approaches
    final preprocessingVariants = {
      'MobileNetV2_BGR': _preprocessMobileNetV2BGR,
      'MobileNetV2_RGB': _preprocessMobileNetV2RGB,
      'Standard_RGB': _preprocessStandardRGB,
      'Standard_BGR': _preprocessStandardBGR,
    };

    for (var variant in preprocessingVariants.entries) {
      try {
        print('\n🧪 Testing: ${variant.key}');
        var input = variant.value(image);

        // Output shape untuk jumlah kelas ikan
        var output = List.filled(1 * trainingClassNames.length, 0.0)
            .reshape([1, trainingClassNames.length]);

        _interpreter!.run(input, output);
        var result = _processModelOutput(output[0]);
        results[variant.key] = result;

        print('   ✅ ${variant.key}: ${result.formattedLabel} '
            '(${(result.confidence * 100).toStringAsFixed(1)}%)');

        // Print semua probabilities untuk analisa
        for (int i = 0; i < output[0].length; i++) {
          print(
              '      ${labels[i]}: ${(output[0][i] * 100).toStringAsFixed(2)}%');
        }
      } catch (e) {
        print('   ❌ ${variant.key} failed: $e');
      }
    }

    return results;
  }

  // ===========================================================================
  // BERBAGAI PREPROCESSING APPROACH UNTUK TESTING - SAMA
  // ===========================================================================

  // 1. MobileNetV2 dengan BGR (standard)
  static List<List<List<List<double>>>> _preprocessMobileNetV2BGR(
      img.Image image) {
    img.Image resized =
        img.copyResize(image, width: inputSize, height: inputSize);

    return List.generate(
      1,
      (_) => List.generate(
        inputSize,
        (i) => List.generate(
            inputSize, (j) => _getPixelBGRMobileNetV2(resized, i, j)),
      ),
    );
  }

  static List<double> _getPixelBGRMobileNetV2(
      img.Image image, int row, int col) {
    if (row >= image.height || col >= image.width) return [0.0, 0.0, 0.0];

    final bytes = image.getBytes();
    final pixelIndex = (row * image.width + col) * image.numChannels;

    double b = 0.0, g = 0.0, r = 0.0;

    if (pixelIndex + 2 < bytes.length && image.numChannels >= 3) {
      b = bytes[pixelIndex].toDouble(); // Blue
      g = bytes[pixelIndex + 1].toDouble(); // Green
      r = bytes[pixelIndex + 2].toDouble(); // Red
    }

    // MobileNetV2 preprocessing: (pixel - 127.5) / 127.5
    return [
      (b - 127.5) / 127.5, // B
      (g - 127.5) / 127.5, // G
      (r - 127.5) / 127.5 // R
    ];
  }

  // 2. MobileNetV2 dengan RGB (channel order dibalik)
  static List<List<List<List<double>>>> _preprocessMobileNetV2RGB(
      img.Image image) {
    img.Image resized =
        img.copyResize(image, width: inputSize, height: inputSize);

    return List.generate(
      1,
      (_) => List.generate(
        inputSize,
        (i) => List.generate(
            inputSize, (j) => _getPixelRGBMobileNetV2(resized, i, j)),
      ),
    );
  }

  static List<double> _getPixelRGBMobileNetV2(
      img.Image image, int row, int col) {
    if (row >= image.height || col >= image.width) return [0.0, 0.0, 0.0];

    final bytes = image.getBytes();
    final pixelIndex = (row * image.width + col) * image.numChannels;

    double r = 0.0, g = 0.0, b = 0.0;

    if (pixelIndex + 2 < bytes.length && image.numChannels >= 3) {
      r = bytes[pixelIndex + 2].toDouble(); // Red (from BGR)
      g = bytes[pixelIndex + 1].toDouble(); // Green (from BGR)
      b = bytes[pixelIndex].toDouble(); // Blue (from BGR)
    }

    // MobileNetV2 preprocessing: (pixel - 127.5) / 127.5
    return [
      (r - 127.5) / 127.5, // R
      (g - 127.5) / 127.5, // G
      (b - 127.5) / 127.5 // B
    ];
  }

  // 3. Standard RGB normalization
  static List<List<List<List<double>>>> _preprocessStandardRGB(
      img.Image image) {
    img.Image resized =
        img.copyResize(image, width: inputSize, height: inputSize);

    return List.generate(
      1,
      (_) => List.generate(
        inputSize,
        (i) => List.generate(
            inputSize, (j) => _getPixelStandardRGB(resized, i, j)),
      ),
    );
  }

  static List<double> _getPixelStandardRGB(img.Image image, int row, int col) {
    if (row >= image.height || col >= image.width) return [0.0, 0.0, 0.0];

    final bytes = image.getBytes();
    final pixelIndex = (row * image.width + col) * image.numChannels;

    double r = 0.0, g = 0.0, b = 0.0;

    if (pixelIndex + 2 < bytes.length && image.numChannels >= 3) {
      r = bytes[pixelIndex + 2].toDouble() / 255.0; // Red
      g = bytes[pixelIndex + 1].toDouble() / 255.0; // Green
      b = bytes[pixelIndex].toDouble() / 255.0; // Blue
    }

    return [r, g, b];
  }

  // 4. Standard BGR normalization
  static List<List<List<List<double>>>> _preprocessStandardBGR(
      img.Image image) {
    img.Image resized =
        img.copyResize(image, width: inputSize, height: inputSize);

    return List.generate(
      1,
      (_) => List.generate(
        inputSize,
        (i) => List.generate(
            inputSize, (j) => _getPixelStandardBGR(resized, i, j)),
      ),
    );
  }

  static List<double> _getPixelStandardBGR(img.Image image, int row, int col) {
    if (row >= image.height || col >= image.width) return [0.0, 0.0, 0.0];

    final bytes = image.getBytes();
    final pixelIndex = (row * image.width + col) * image.numChannels;

    double b = 0.0, g = 0.0, r = 0.0;

    if (pixelIndex + 2 < bytes.length && image.numChannels >= 3) {
      b = bytes[pixelIndex].toDouble() / 255.0; // Blue
      g = bytes[pixelIndex + 1].toDouble() / 255.0; // Green
      r = bytes[pixelIndex + 2].toDouble() / 255.0; // Red
    }

    return [b, g, r];
  }

  // PROCESS MODEL OUTPUT - TIDAK PERLU DIUBAH (otomatis handle jumlah kelas)
  static ScanResult _processModelOutput(List<double> probabilities) {
    double bestConfidence = 0.0;
    int bestIndex = 0;

    for (int i = 0; i < probabilities.length; i++) {
      if (probabilities[i] > bestConfidence) {
        bestConfidence = probabilities[i];
        bestIndex = i;
      }
    }

    String bestLabel =
        bestIndex < labels.length ? labels[bestIndex] : labels[0];
    CollectionItem? collection =
        CollectionItem.getCollectionFromLabel(bestLabel);

    return ScanResult(
      rawLabel: bestLabel,
      formattedLabel: _formatLabel(bestLabel),
      confidence: bestConfidence,
      collection: collection,
    );
  }

  // SIMULATION MODE (fallback) - DIPERBARUI untuk ikan
  static Future<ScanResult> _runSimulationAnalysis(String imagePath) async {
    print('🔄 Running simulation analysis untuk ikan...');
    await Future.delayed(const Duration(seconds: 1));

    String bestLabel = _predictFromFilename(imagePath);
    double confidence = 0.85;

    CollectionItem? collection =
        CollectionItem.getCollectionFromLabel(bestLabel);

    print(
        '🎭 Simulation: $bestLabel (${(confidence * 100).toStringAsFixed(1)}%)');

    return ScanResult(
      rawLabel: bestLabel,
      formattedLabel: _formatLabel(bestLabel),
      confidence: confidence,
      collection: collection,
    );
  }

  static String _predictFromFilename(String imagePath) {
    String filename = imagePath.toLowerCase();

    if (filename.contains('mas') || filename.contains('goldfish'))
      return 'ikan_mas';
    if (filename.contains('nila') || filename.contains('tilapia'))
      return 'ikan_nila';
    if (filename.contains('gurame') || filename.contains('goramy'))
      return 'ikan_gurame';
    if (filename.contains('bawal') || filename.contains('pomfret'))
      return 'ikan_bawal';
    if (filename.contains('patin') || filename.contains('pangasiidae'))
      return 'ikan_patin';
    if (filename.contains('mujair') || filename.contains('oreochromis'))
      return 'ikan_mujair';

    if (filename.contains('unknown') || filename.contains('tidak_dikenal'))
      return 'unknown';

    return labels.isNotEmpty ? labels[0] : 'ikan_mas';
  }

  static String _formatLabel(String rawLabel) {
    Map<String, String> specialCases = {
      'ikan_mas': 'Ikan Mas',
      'ikan_nila': 'Ikan Nila',
      'ikan_gurame': 'Ikan Gurame',
      'ikan_patin': 'Ikan Patin',
      'ikan_bawal': 'Ikan Bawal',
      'unknown': 'Jenis Ikan Tidak Dikenal',
    };
    return specialCases[rawLabel] ?? rawLabel;
  }

  static ScanResult _getFallbackResult() {
    String rawLabel = labels.isNotEmpty ? labels[0] : 'ikan_mas';
    CollectionItem? collection =
        CollectionItem.getCollectionFromLabel(rawLabel);

    return ScanResult(
      rawLabel: rawLabel,
      formattedLabel: _formatLabel(rawLabel),
      confidence: 0.5,
      collection: collection,
    );
  }

  static List<CollectionItem> getAvailableCollections() {
    return CollectionItem.sampleData;
  }

  static String getModelStatus() {
    return _interpreter == null ? 'Simulation Mode' : 'TensorFlow Lite Mode';
  }

  static Future<void> disposeModel() async {
    _interpreter?.close();
    isModelLoaded = false;
    _interpreter = null;
    print('✅ TensorFlow model disposed');
  }
}

class ScanResult {
  final String rawLabel;
  final String formattedLabel;
  final double confidence;
  final CollectionItem? collection;

  ScanResult({
    required this.rawLabel,
    required this.formattedLabel,
    required this.confidence,
    this.collection,
  });

  bool get hasCollection => collection != null;
  String get collectionId => collection?.id ?? '';
  bool get isConfident => confidence >= TensorFlowService.confidenceThreshold;

  @override
  String toString() {
    return 'ScanResult{label: $formattedLabel, confidence: ${(confidence * 100).toStringAsFixed(1)}%}';
  }
}
