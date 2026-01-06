import 'package:flutter/material.dart';
import 'dart:async';
import '../../../core/constants/colors.dart';
import '../../../core/constants/dimensions.dart';
import '../../../core/constants/typography.dart';
import '../../../shared/widgets/custom_footer.dart';
import '../../scan/pages/scan_page.dart';
import '../../../services/tensorflow_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  late Timer _timer;
  bool _isLoadingScan = false;

  // Update carousel items dengan gambar pemancingan
  final List<Map<String, dynamic>> _carouselItems = [
    {
      'image': 'assets/images/carousel/carousel1.jpg',
      'color': AppColors.primary,
    },
    {
      'image': 'assets/images/carousel/carousel2.jpg',
      'color': AppColors.secondary,
    },
    {
      'image': 'assets/images/carousel/carousel3.jpg',
      'color': AppColors.accent,
    },
  ];

  @override
  void initState() {
    super.initState();
    _startAutoCarousel();
    _preloadModel();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer.cancel();
    super.dispose();
  }

  void _startAutoCarousel() {
    _timer = Timer.periodic(const Duration(seconds: 5), (Timer timer) {
      if (_currentPage < _carouselItems.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }

      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void _preloadModel() async {
    try {
      await TensorFlowService.initializeModel();
      print('Model TensorFlow berhasil di-load');
    } catch (e) {
      print('Error loading model: $e');
    }
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  Future<void> _handleScanObject() async {
    if (_isLoadingScan) return;

    setState(() {
      _isLoadingScan = true;
    });

    try {
      if (mounted) {
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ScanPage()),
        );
      }
    } catch (e) {
      print('Error during scan: $e');
      _showErrorDialog('Gagal membuka halaman scan');
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingScan = false;
        });
      }
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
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
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildCustomAppBarWithLogo(),
      body: SafeArea(
        child: Column(
          children: [
            // Carousel Section
            _buildCarouselSection(),

            // Grid Features Section - DIUBAH SESUAI KEBUTUHAN
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.marginStandard),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppDimensions.marginStandard,
                  mainAxisSpacing: AppDimensions.marginStandard,
                  childAspectRatio: 1.1,
                  children: [
                    // PROFIL PEMANCINGAN
                    _buildFeatureCard(
                      context,
                      'Profil Usaha',
                      Icons.business,
                      AppColors.primary,
                      () => Navigator.pushNamed(context, '/profile'),
                    ),
                    // INFORMASI TIKET
                    _buildFeatureCard(
                      context,
                      'Informasi Tiket',
                      Icons.confirmation_number_outlined,
                      AppColors.accent2,
                      () => Navigator.pushNamed(context, '/tickets'),
                    ),
                    // KOLEKSI IKAN
                    _buildFeatureCard(
                      context,
                      'Koleksi Ikan',
                      Icons.set_meal,
                      AppColors.secondary,
                      () => Navigator.pushNamed(context, '/collection'),
                    ),
                    // SCAN OBJEK
                    _buildFeatureCard(
                      context,
                      'Scan Ikan',
                      Icons.camera_alt,
                      const Color.fromARGB(255, 254, 0, 0),
                      _handleScanObject,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomFooter(currentPage: '/'),
    );
  }

  // AppBar dengan Logo - DIUBAH
  PreferredSizeWidget _buildCustomAppBarWithLogo() {
    return AppBar(
      backgroundColor: AppColors.primary,
      elevation: AppDimensions.appBarElevation,
      centerTitle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(AppDimensions.borderRadius),
        ),
      ),
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(AppDimensions.borderRadiusSmall),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: _buildAppLogo(),
        ),
      ),
      title: Text(
        'MJ AnglerVision', // NAMA DIUBAH
        style: AppTypography.h2.copyWith(
          color: AppColors.textInverted, // WARNA TEXT DIUBAH
        ),
      ),
    );
  }

  // Widget Logo Aplikasi - DIUBAH
  Widget _buildAppLogo() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Image.asset(
        'assets/images/logo/logo.png',
        width: 55,
        height: 50,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius:
                  BorderRadius.circular(AppDimensions.borderRadiusSmall),
            ),
            child: Icon(
              Icons.beach_access,
              color: Colors.white,
              size: 20,
            ),
          );
        },
      ),
    );
  }

  Widget _buildCarouselSection() {
    return Container(
      height: 240,
      margin: const EdgeInsets.all(AppDimensions.marginStandard),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusLarge),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: _onPageChanged,
            itemCount: _carouselItems.length,
            itemBuilder: (context, index) {
              return _buildCarouselItem(index);
            },
          ),
          Positioned(
            bottom: 12,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: _buildPageIndicator(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCarouselItem(int index) {
    final item = _carouselItems[index];

    final String imagePath = item['image'] as String? ?? '';
    final String title = item['title'] as String? ?? '';
    final String description = item['description'] as String? ?? '';
    final Color color = item['color'] as Color? ?? AppColors.primary;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusLarge),
      ),
      child: Stack(
        children: [
          _buildCarouselImage(imagePath, color),
          Container(
            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(AppDimensions.borderRadiusLarge),
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withOpacity(0.6),
                  Colors.transparent,
                  Colors.transparent,
                  Colors.black.withOpacity(0.2),
                ],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.h2.copyWith(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: AppTypography.body.copyWith(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCarouselImage(String imagePath, Color fallbackColor) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusLarge),
        color: fallbackColor.withOpacity(0.3),
      ),
      child: Image.asset(
        imagePath,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(AppDimensions.borderRadiusLarge),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  fallbackColor.withOpacity(0.8),
                  fallbackColor.withOpacity(0.4),
                ],
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.pool, // ICON DIUBAH
                    size: 40,
                    color: Colors.white.withOpacity(0.8),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Pemancingan', // TEXT DIUBAH
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  List<Widget> _buildPageIndicator() {
    List<Widget> indicators = [];
    for (int i = 0; i < _carouselItems.length; i++) {
      indicators.add(
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          width: _currentPage == i ? 20 : 8,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: _currentPage == i
                ? Colors.white
                : Colors.white.withOpacity(0.5),
          ),
        ),
      );
    }
    return indicators;
  }

  Widget _buildFeatureCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    final isScanCard = title == 'Scan Ikan';

    return Card(
      elevation: AppDimensions.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
        onTap: isScanCard && _isLoadingScan ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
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
                      color: isScanCard && _isLoadingScan ? Colors.grey : color,
                    ),
                  ),
                  if (isScanCard && _isLoadingScan)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color: AppColors.waterDark,
                          shape: BoxShape.circle,
                        ),
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: isScanCard && _isLoadingScan
                      ? Colors.grey
                      : AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (isScanCard && _isLoadingScan)
                const Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Text(
                    'Loading...',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
