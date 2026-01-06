import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/dimensions.dart';
import '../../../core/constants/typography.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_footer.dart';
import '../models/fishing_tip_model.dart';

class FishingTipsPage extends StatelessWidget {
  final String fishName;
  final String fishId;

  const FishingTipsPage({
    super.key,
    required this.fishName,
    required this.fishId,
  });

  @override
  Widget build(BuildContext context) {
    final List<FishingTip> tips = FishingTip.getTipsByFishType(fishName);

    // Pisahkan tips berdasarkan kategori
    final List<FishingTip> waktuTips =
        tips.where((tip) => tip.category == 'Waktu').toList();
    final List<FishingTip> lokasiTips =
        tips.where((tip) => tip.category == 'Lokasi').toList();
    final List<FishingTip> teknikTips =
        tips.where((tip) => tip.category == 'Teknik').toList();
    final List<FishingTip> perlengkapanTips =
        tips.where((tip) => tip.category == 'Perlengkapan').toList();
    final List<FishingTip> umpanTips =
        tips.where((tip) => tip.category == 'Umpan').toList();
    final List<FishingTip> otherTips = tips
        .where((tip) => !['Waktu', 'Lokasi', 'Teknik', 'Perlengkapan', 'Umpan']
            .contains(tip.category))
        .toList();

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Tips Memancing $fishName',
        showBackButton: true,
      ),
      body: tips.isEmpty
          ? _buildEmptyState(context)
          : SingleChildScrollView(
              child: Column(
                children: [
                  // Header Banner
                  _buildHeaderBanner(),

                  // Section 1: Waktu
                  if (waktuTips.isNotEmpty)
                    _buildSection(
                      title: '⏰ Waktu Terbaik',
                      subtitle: 'Waktu optimal untuk memancing $fishName',
                      icon: Icons.access_time,
                      color: Colors.orange,
                      tips: waktuTips,
                    ),

                  // Section 2: Lokasi
                  if (lokasiTips.isNotEmpty)
                    _buildSection(
                      title: '📍 Lokasi Ideal',
                      subtitle: 'Tempat terbaik untuk menemukan $fishName',
                      icon: Icons.location_on,
                      color: Colors.purple,
                      tips: lokasiTips,
                    ),

                  // Section 3: Teknik
                  if (teknikTips.isNotEmpty)
                    _buildSection(
                      title: '🎣 Teknik Memancing',
                      subtitle: 'Trik jitu mancing $fishName',
                      icon: Icons.architecture,
                      color: Colors.blue,
                      tips: teknikTips,
                    ),

                  // Section 4: Perlengkapan
                  if (perlengkapanTips.isNotEmpty)
                    _buildSection(
                      title: '🎒 Perlengkapan',
                      subtitle: 'Alat yang direkomendasikan',
                      icon: Icons.build,
                      color: Colors.red,
                      tips: perlengkapanTips,
                    ),

                  // Section 5: Umpan
                  if (umpanTips.isNotEmpty) _buildUmpanSection(umpanTips),

                  // Section 6: Tips Lainnya
                  if (otherTips.isNotEmpty) _buildOtherTipsSection(otherTips),

                  // Footer
                  _buildPageFooter(),

                  const SizedBox(height: 80), // Space untuk bottom navigation
                ],
              ),
            ),
      bottomNavigationBar: const CustomFooter(currentPage: '/collection'),
    );
  }

  Widget _buildHeaderBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color.fromARGB(255, 77, 242, 0),
            AppColors.primary.withOpacity(0.8),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.tips_and_updates,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  'Tips Memancing $fishName',
                  style: AppTypography.h1.copyWith(
                    color: Colors.white,
                    fontSize: 24,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Panduan lengkap untuk hasil memancing optimal',
            style: AppTypography.body.copyWith(
              color: Colors.white.withOpacity(0.9),
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required List<FishingTip> tips,
  }) {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTypography.h2.copyWith(
                          color: AppColors.textPrimary,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: AppTypography.body.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Tips List
          ...tips.map((tip) => _buildTipCard(tip, color)).toList(),

          const SizedBox(height: 24), // Spacing antar section
        ],
      ),
    );
  }

  Widget _buildTipCard(FishingTip tip, Color sectionColor) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: sectionColor.withOpacity(0.15)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: sectionColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check_circle,
              color: sectionColor,
              size: 18,
            ),
          ),

          const SizedBox(width: 12),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                if (tip.title.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text(
                      tip.title,
                      style: AppTypography.body.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                        fontSize: 16,
                      ),
                    ),
                  ),

                // Description
                Text(
                  tip.description,
                  style: AppTypography.body.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUmpanSection(List<FishingTip> umpanTips) {
    // Pisahkan umpan alami dan racikan
    final List<FishingTip> umpanAlami = _getUmpanAlami(umpanTips);
    final List<FishingTip> umpanRacikan = _getUmpanRacikan(umpanTips);

    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.green.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.restaurant,
                    color: Colors.green,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '🍴 Umpan Terbaik',
                        style: AppTypography.h2.copyWith(
                          color: AppColors.textPrimary,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Pilihan umpan paling efektif untuk $fishName',
                        style: AppTypography.body.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Umpan Alami
          if (umpanAlami.isNotEmpty) ...[
            _buildUmpanSubSection(
              title: '🌿 Umpan Alami',
              color: Colors.green,
              tips: umpanAlami,
            ),
            const SizedBox(height: 16),
          ],

          // Umpan Racikan
          if (umpanRacikan.isNotEmpty) ...[
            _buildUmpanSubSection(
              title: '🧪 Umpan Racikan',
              color: Colors.orange,
              tips: umpanRacikan,
            ),
            const SizedBox(height: 16),
          ],

          // Tips Umum Umpan
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.green.withOpacity(0.1)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.lightbulb,
                      color: Colors.green,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '💡 Tips Penting',
                      style: AppTypography.body.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '• Gunakan umpan segar untuk hasil terbaik\n'
                  '• Sesuaikan ukuran umpan dengan target ikan\n'
                  '• Perhatikan reaksi ikan terhadap jenis umpan berbeda',
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24), // Spacing antar section
        ],
      ),
    );
  }

  Widget _buildUmpanSubSection({
    required String title,
    required Color color,
    required List<FishingTip> tips,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // SubSection Header
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(
                  title.contains('Alami') ? Icons.nature : Icons.science,
                  color: color,
                  size: 16,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: AppTypography.body.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),

        // Tips List
        ...tips.map((tip) => _buildUmpanItem(tip, color)).toList(),
      ],
    );
  }

  Widget _buildUmpanItem(FishingTip tip, Color color) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check,
              color: color,
              size: 14,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                if (tip.title.isNotEmpty && tip.title != 'Umpan')
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      tip.title,
                      style: AppTypography.bodySmall.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),

                // Description
                Text(
                  tip.description,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOtherTipsSection(List<FishingTip> otherTips) {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.info,
                    color: AppColors.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '📝 Tips Tambahan',
                        style: AppTypography.h2.copyWith(
                          color: AppColors.textPrimary,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Informasi berguna lainnya',
                        style: AppTypography.body.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Tips List
          ...otherTips.map((tip) => _buildOtherTipCard(tip)).toList(),

          const SizedBox(height: 24), // Spacing antar section
        ],
      ),
    );
  }

  Widget _buildOtherTipCard(FishingTip tip) {
    final color = _getCategoryColor(tip.category);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.15)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _getCategoryIcon(tip.category),
                  color: color,
                  size: 12,
                ),
                const SizedBox(width: 6),
                Text(
                  tip.category,
                  style: AppTypography.bodySmall.copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // Title
          Text(
            tip.title,
            style: AppTypography.body.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 8),

          // Description
          Text(
            tip.description,
            style: AppTypography.body.copyWith(
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageFooter() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Icon(
            Icons.celebration,
            color: AppColors.primary,
            size: 40,
          ),
          const SizedBox(height: 16),
          Text(
            'Selamat Memancing!',
            style: AppTypography.h2.copyWith(
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Dengan tips ini, semoga Anda mendapatkan hasil memancing yang optimal.',
            style: AppTypography.body.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            '🎣 Semoga sukses!',
            style: AppTypography.body.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.marginStandard),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.tips_and_updates_outlined,
              size: 80,
              color: AppColors.textSecondary.withOpacity(0.3),
            ),
            const SizedBox(height: AppDimensions.paddingDefault),
            Text(
              'Tips Belum Tersedia',
              style: AppTypography.h2.copyWith(
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.paddingDefault),
            Text(
              'Tips memancing untuk $fishName akan segera tersedia',
              style: AppTypography.body.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.paddingLarge),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(AppDimensions.borderRadius),
                ),
              ),
              child: const Text('Kembali ke Detail Ikan'),
            ),
          ],
        ),
      ),
    );
  }

  // Helper methods untuk pemisahan umpan
  List<FishingTip> _getUmpanAlami(List<FishingTip> umpanTips) {
    return umpanTips
        .where((tip) =>
            tip.description.toLowerCase().contains('cacing') ||
            tip.description.toLowerCase().contains('udang') ||
            tip.description.toLowerCase().contains('lumut') ||
            tip.description.toLowerCase().contains('jangkrik') ||
            tip.description.toLowerCase().contains('usus') ||
            tip.description.toLowerCase().contains('ayam') ||
            tip.description.toLowerCase().contains('pisang') ||
            tip.description.toLowerCase().contains('daun') ||
            tip.description.toLowerCase().contains('alami') ||
            tip.title.toLowerCase().contains('alami'))
        .toList();
  }

  List<FishingTip> _getUmpanRacikan(List<FishingTip> umpanTips) {
    return umpanTips
        .where((tip) =>
            tip.description.toLowerCase().contains('pelet') ||
            tip.description.toLowerCase().contains('racik') ||
            tip.description.toLowerCase().contains('buatan') ||
            tip.description.toLowerCase().contains('campur') ||
            tip.description.toLowerCase().contains('tepung') ||
            tip.description.toLowerCase().contains('aroma') ||
            tip.title.toLowerCase().contains('racik'))
        .toList();
  }

  // Helper methods untuk icon dan warna kategori
  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Waktu':
        return Colors.orange;
      case 'Umpan':
        return Colors.green;
      case 'Teknik':
        return Colors.blue;
      case 'Lokasi':
        return Colors.purple;
      case 'Perlengkapan':
        return Colors.red;
      default:
        return AppColors.primary;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Waktu':
        return Icons.access_time;
      case 'Umpan':
        return Icons.restaurant;
      case 'Teknik':
        return Icons.architecture;
      case 'Lokasi':
        return Icons.location_on;
      case 'Perlengkapan':
        return Icons.build;
      default:
        return Icons.info;
    }
  }
}
