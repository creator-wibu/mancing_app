import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/dimensions.dart';
import '../../../core/constants/typography.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_footer.dart';
import '../models/collection_model.dart';
import 'recipes_page.dart';
import 'fishing_tips_page.dart';

class CollectionDetailPage extends StatefulWidget {
  final String collectionId;

  const CollectionDetailPage({super.key, required this.collectionId});

  @override
  State<CollectionDetailPage> createState() => _CollectionDetailPageState();
}

class _CollectionDetailPageState extends State<CollectionDetailPage> {
  late FlutterTts flutterTts;
  bool isSpeaking = false;
  bool isLoadingTts = false;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  void _initTts() async {
    flutterTts = FlutterTts();
    await flutterTts.setLanguage("id-ID");
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.setVolume(1.0);
    await flutterTts.setPitch(1.0);

    flutterTts.setStartHandler(() {
      setState(() {
        isSpeaking = true;
        isLoadingTts = false;
      });
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        isSpeaking = false;
        isLoadingTts = false;
      });
    });

    flutterTts.setErrorHandler((msg) {
      setState(() {
        isSpeaking = false;
        isLoadingTts = false;
      });
    });
  }

  Future<void> _speakDescription(String text) async {
    if (isSpeaking) {
      await _stopSpeaking();
    } else {
      setState(() => isLoadingTts = true);
      await flutterTts.speak(text);
    }
  }

  Future<void> _stopSpeaking() async {
    await flutterTts.stop();
    setState(() {
      isSpeaking = false;
      isLoadingTts = false;
    });
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  CollectionItem? _getCollection() {
    try {
      return CollectionItem.sampleData.firstWhere(
        (item) => item.id == widget.collectionId,
      );
    } catch (e) {
      return null;
    }
  }

  // Method untuk mendapatkan informasi gizi berdasarkan jenis ikan
  Map<String, String> _getNutritionInfo(String fishName) {
    switch (fishName) {
      case 'Ikan Mas':
        return {
          'protein': '16-20 gram per 100 gram',
          'lemak': '2-5 gram per 100 gram',
          'kalori': '90-120 kkal per 100 gram',
          'manfaat': 'Sumber protein, omega-3, vitamin D, dan selenium'
        };
      case 'Ikan Nila':
        return {
          'protein': '20-26 gram per 100 gram',
          'lemak': '1-3 gram per 100 gram',
          'kalori': '95-110 kkal per 100 gram',
          'manfaat': 'Rendah lemak, tinggi protein, sumber fosfor dan selenium'
        };
      case 'Ikan Gurame':
        return {
          'protein': '18-22 gram per 100 gram',
          'lemak': '2-4 gram per 100 gram',
          'kalori': '100-130 kkal per 100 gram',
          'manfaat': 'Daging lembut, sumber protein, omega-3, dan mineral'
        };
      case 'Ikan Bawal':
        return {
          'protein': '17-21 gram per 100 gram',
          'lemak': '3-6 gram per 100 gram',
          'kalori': '110-140 kkal per 100 gram',
          'manfaat': 'Sumber omega-6, protein, dan vitamin B kompleks'
        };
      case 'Ikan Patin':
        return {
          'protein': '15-18 gram per 100 gram',
          'lemak': '5-8 gram per 100 gram',
          'kalori': '120-150 kkal per 100 gram',
          'manfaat': 'Rendah kolesterol, sumber omega-3 dan omega-9'
        };
      case 'Ikan Mujair':
        return {
          'protein': '19-23 gram per 100 gram',
          'lemak': '1-2 gram per 100 gram',
          'kalori': '85-105 kkal per 100 gram',
          'manfaat': 'Rendah lemak, tinggi protein, sumber fosfor dan kalsium'
        };
      default:
        return {'protein': '-', 'lemak': '-', 'kalori': '-', 'manfaat': '-'};
    }
  }

  // Method untuk mendapatkan klasifikasi ilmiah lengkap
  Map<String, String> _getScientificClassification(String fishName) {
    switch (fishName) {
      case 'Ikan Mas':
        return {
          'kingdom': 'Animalia',
          'filum': 'Chordata',
          'kelas': 'Actinopterygii',
          'ordo': 'Cypriniformes',
          'famili': 'Cyprinidae',
          'genus': 'Cyprinus',
          'spesies': 'Cyprinus carpio',
        };
      case 'Ikan Nila':
        return {
          'kingdom': 'Animalia',
          'filum': 'Chordata',
          'kelas': 'Actinopterygii',
          'ordo': 'Cichliformes',
          'famili': 'Cichlidae',
          'genus': 'Oreochromis',
          'spesies': 'Oreochromis niloticus',
        };
      case 'Ikan Gurame':
        return {
          'kingdom': 'Animalia',
          'filum': 'Chordata',
          'kelas': 'Actinopterygii',
          'ordo': 'Anabantiformes',
          'famili': 'Osphronemidae',
          'genus': 'Osphronemus',
          'spesies': 'Osphronemus goramy',
        };
      case 'Ikan Bawal':
        return {
          'kingdom': 'Animalia',
          'filum': 'Chordata',
          'kelas': 'Actinopterygii',
          'ordo': 'Characiformes',
          'famili': 'Serrasalmidae',
          'genus': 'Colossoma',
          'spesies': 'Colossoma macropomum',
        };
      case 'Ikan Patin':
        return {
          'kingdom': 'Animalia',
          'filum': 'Chordata',
          'kelas': 'Actinopterygii',
          'ordo': 'Siluriformes',
          'famili': 'Pangasiidae',
          'genus': 'Pangasius',
          'spesies': 'Pangasius pangasius',
        };
      case 'Ikan Mujair':
        return {
          'kingdom': 'Animalia',
          'filum': 'Chordata',
          'kelas': 'Actinopterygii',
          'ordo': 'Cichliformes',
          'famili': 'Cichlidae',
          'genus': 'Oreochromis',
          'spesies': 'O. mossambicus',
        };
      default:
        return {
          'kingdom': 'Animalia',
          'filum': 'Chordata',
          'kelas': 'Actinopterygii',
          'ordo': '-',
          'famili': '-',
          'genus': '-',
          'spesies': '-',
        };
    }
  }

  void _navigateToRecipes(BuildContext context, CollectionItem collection) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RecipesPage(
          fishName: collection.title,
          fishId: collection.id,
        ),
      ),
    );
  }

  void _navigateToFishingTips(BuildContext context, CollectionItem collection) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FishingTipsPage(
          fishName: collection.title,
          fishId: collection.id,
        ),
      ),
    );
  }

  void _showImageDialog(
      BuildContext context, String imagePath, String imageName) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: Stack(
            children: [
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(AppDimensions.borderRadius),
                  color: Colors.black,
                ),
                child: ClipRRect(
                  borderRadius:
                      BorderRadius.circular(AppDimensions.borderRadius),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.broken_image,
                              size: 50,
                              color: Colors.white,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Gambar tidak dapat dimuat',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 10,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(AppDimensions.borderRadius),
                      bottomRight: Radius.circular(AppDimensions.borderRadius),
                    ),
                  ),
                  child: Text(
                    imageName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Ikan Air Tawar':
        return AppColors.primary;
      case 'Ikan Hias':
        return Colors.purple;
      case 'Ikan Konsumsi':
        return Colors.orange;
      case 'Ikan Predator':
        return Colors.red;
      case 'Ikan Langka':
        return Colors.amber;
      default:
        return AppColors.secondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final collection = _getCollection();

    if (collection == null) {
      return Scaffold(
        appBar: const CustomAppBar(
          title: 'Ikan Tidak Ditemukan',
          showBackButton: true,
        ),
        body: const Center(
          child: Text('Jenis ikan yang Anda cari tidak ditemukan.'),
        ),
        bottomNavigationBar: const CustomFooter(currentPage: '/collection'),
      );
    }

    final bool hasImages = collection.images.isNotEmpty;
    final String mainImage = hasImages ? collection.images[0] : '';
    final List<String> galleryImages =
        collection.images.length > 1 ? collection.images.sublist(1) : [];
    final nutritionInfo = _getNutritionInfo(collection.title);
    final scientificClassification =
        _getScientificClassification(collection.title);

    return Scaffold(
      appBar: CustomAppBar(
        title: collection.title,
        showBackButton: true,
      ),
      body: Stack(
        children: [
          // Konten utama yang bisa di-scroll
          SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.marginStandard),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Main Image - gambar pertama
                if (hasImages) _buildMainImage(mainImage, collection),

                const SizedBox(height: AppDimensions.paddingLarge),

                // Kategori
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: collection.categories
                      .map((category) => _buildCategoryChip(category))
                      .toList(),
                ),

                const SizedBox(height: AppDimensions.paddingLarge),

                // Deskripsi dengan TTS
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Deskripsi Ikan',
                        style: AppTypography.h2,
                      ),
                    ),
                    const SizedBox(width: AppDimensions.paddingDefault),
                    _buildTtsButton(collection.description),
                  ],
                ),
                const SizedBox(height: AppDimensions.paddingDefault),
                Text(
                  collection.description,
                  style: AppTypography.body,
                  textAlign: TextAlign.justify,
                ),

                const SizedBox(height: AppDimensions.paddingLarge),

                // Section Klasifikasi Ilmiah
                _buildScientificClassificationSection(
                    collection, scientificClassification),

                const SizedBox(height: AppDimensions.paddingLarge),

                // Informasi Detail dengan gizi dan manfaat
                Card(
                  elevation: AppDimensions.cardElevation,
                  child: Padding(
                    padding: const EdgeInsets.all(AppDimensions.paddingLarge),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Informasi Detail',
                          style: AppTypography.h3,
                        ),
                        const SizedBox(height: AppDimensions.paddingDefault),
                        _buildInfoRow('Ukuran', collection.size),
                        _buildInfoRow('Habitat', collection.habitat),
                        _buildInfoRow(
                            'Tingkat Kesulitan', collection.difficulty),

                        // Informasi Gizi
                        const SizedBox(height: AppDimensions.paddingDefault),
                        Text(
                          'Informasi Gizi (per 100 gram)',
                          style: AppTypography.body.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        _buildInfoRow('Protein', nutritionInfo['protein']!),
                        _buildInfoRow('Lemak', nutritionInfo['lemak']!),
                        _buildInfoRow('Kalori', nutritionInfo['kalori']!),

                        // Manfaat Kesehatan
                        const SizedBox(height: AppDimensions.paddingDefault),
                        Text(
                          'Manfaat Kesehatan',
                          style: AppTypography.body.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          nutritionInfo['manfaat']!,
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppDimensions.paddingLarge),

                // Gallery Images
                if (galleryImages.isNotEmpty) ...[
                  Text(
                    'Galeri Ikan',
                    style: AppTypography.h2,
                  ),
                  const SizedBox(height: AppDimensions.paddingDefault),
                  _buildGallerySection(context, galleryImages),
                  const SizedBox(height: AppDimensions.paddingLarge),
                ],

                // Spacer untuk memberi ruang bagi tombol aksi yang sticky
                const SizedBox(
                    height: 80), // Sesuaikan dengan tinggi tombol aksi
              ],
            ),
          ),

          // Tombol Aksi Sticky di bagian bawah
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _buildStickyActionButtons(context, collection),
          ),
        ],
      ),
      bottomNavigationBar: const CustomFooter(currentPage: '/collection'),
    );
  }

  // Widget untuk Tombol Aksi Sticky - BARU
  Widget _buildStickyActionButtons(
      BuildContext context, CollectionItem collection) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.marginStandard),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
        border: Border(
          top: BorderSide(
            color: AppColors.border.withOpacity(0.3),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                _navigateToRecipes(context, collection);
              },
              icon: Icon(Icons.restaurant_menu,
                  color: const Color.fromARGB(255, 255, 234, 49)),
              label: Text(
                'Resep Masakan',
                style: TextStyle(color: Color.fromARGB(255, 255, 234, 49)),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 253, 18, 18),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(AppDimensions.borderRadius),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                _navigateToFishingTips(context, collection);
              },
              icon: Icon(Icons.tips_and_updates,
                  color: const Color.fromARGB(255, 255, 234, 49)),
              label: Text(
                'Tips Memancing',
                style: TextStyle(color: Color.fromARGB(255, 255, 234, 49)),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(AppDimensions.borderRadius),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget untuk Section Klasifikasi Ilmiah
  Widget _buildScientificClassificationSection(
      CollectionItem collection, Map<String, String> classification) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          Row(
            children: [
              Icon(
                Icons.science,
                color: AppColors.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Klasifikasi Ilmiah',
                style: AppTypography.h3.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Grid Klasifikasi
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 8,
            childAspectRatio: 3,
            children: [
              _buildClassificationItem('Kingdom', classification['kingdom']!),
              _buildClassificationItem('Filum', classification['filum']!),
              _buildClassificationItem('Kelas', classification['kelas']!),
              _buildClassificationItem('Ordo', classification['ordo']!),
              _buildClassificationItem('Famili', classification['famili']!),
              _buildClassificationItem('Genus', classification['genus']!),
              _buildClassificationItem('Spesies', classification['spesies']!,
                  isSpecies: true),
            ],
          ),
        ],
      ),
    );
  }

  // Widget untuk item klasifikasi
  Widget _buildClassificationItem(String label, String value,
      {bool isSpecies = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTypography.caption.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: isSpecies
                ? AppTypography.bodySmall.copyWith(
                    fontStyle: FontStyle.italic,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  )
                : AppTypography.bodySmall.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
          ),
        ],
      ),
    );
  }

  // Widget untuk tombol TTS
  Widget _buildTtsButton(String text) {
    return Container(
      decoration: BoxDecoration(
        color: isSpeaking ? AppColors.error : AppColors.primary,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
      ),
      child: IconButton(
        icon: isLoadingTts
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Icon(
                isSpeaking ? Icons.stop : Icons.volume_up,
                color: Colors.white,
                size: AppDimensions.iconSizeMedium,
              ),
        onPressed: () => _speakDescription(text),
        tooltip: isSpeaking ? 'Hentikan' : 'Dengarkan Deskripsi',
      ),
    );
  }

  Widget _buildMainImage(String mainImage, CollectionItem collection) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: AppDimensions.imageHeightLarge,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                _getCategoryColor(collection.categories.first).withOpacity(0.1),
                AppColors.waterLight.withOpacity(0.3),
              ],
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
            child: Image.asset(
              mainImage,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        _getCategoryColor(collection.categories.first)
                            .withOpacity(0.1),
                        AppColors.waterLight.withOpacity(0.3),
                      ],
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.set_meal,
                          size: AppDimensions.iconSizeXLarge,
                          color: _getCategoryColor(collection.categories.first),
                        ),
                        const SizedBox(height: AppDimensions.paddingDefault),
                        Text(
                          collection.title,
                          style: AppTypography.h3.copyWith(
                            color:
                                _getCategoryColor(collection.categories.first),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGallerySection(BuildContext context, List<String> images) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8.0,
        mainAxisSpacing: 8.0,
        childAspectRatio: 1.0,
      ),
      itemCount: images.length,
      itemBuilder: (context, index) {
        return _buildGalleryImage(context, images[index], index);
      },
    );
  }

  Widget _buildGalleryImage(BuildContext context, String imagePath, int index) {
    return GestureDetector(
      onTap: () {
        _showImageDialog(context, imagePath, 'Gambar ${index + 1}');
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
          child: Stack(
            children: [
              Image.asset(
                imagePath,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: AppColors.primary.withOpacity(0.1),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.set_meal,
                            color: AppColors.textSecondary,
                            size: 24,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Galeri ${index + 1}',
                            style: AppTypography.caption.copyWith(
                              color: AppColors.textSecondary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              Positioned(
                bottom: 4,
                right: 4,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.zoom_in,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String category) {
    return Chip(
      label: Text(
        category,
        style: AppTypography.caption.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      backgroundColor: _getCategoryColor(category),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.paddingSmall),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              '$label:',
              style: AppTypography.body.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTypography.body,
            ),
          ),
        ],
      ),
    );
  }
}
