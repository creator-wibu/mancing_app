import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/dimensions.dart';
import '../../../core/constants/typography.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_footer.dart';
import '../widgets/developer_card.dart';
import '../../home/pages/home_page.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  void _navigateToHome(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const HomePage()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Tentang Aplikasi',
        showBackButton: true,
        onBackPressed: () => _navigateToHome(context),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.marginStandard),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              title: 'Tujuan Aplikasi',
              icon: Icons.flag,
              child: const Text(
                'Aplikasi Kolam Pemancingan adalah platform digital yang dirancang untuk meningkatkan pengalaman memancing dengan memanfaatkan teknologi modern. '
                'Aplikasi ini bertujuan untuk memudahkan pengunjung dalam mengenal berbagai jenis ikan, informasi tiket, dan fasilitas kolam pemancingan melalui fitur-fitur inovatif.\n\n'
                'Memberikan pengalaman memancing yang lebih edukatif dan menyenangkan dengan dukungan teknologi terkini. '
                'Mendorong wisata memancing yang lebih modern dan digital, serta mendukung pelestarian ekosistem perairan melalui edukasi yang interaktif.',
                style: AppTypography.body,
                textAlign: TextAlign.justify,
              ),
            ),
            const SizedBox(height: AppDimensions.paddingLarge),
            _buildSection(
              title: 'Fitur Utama',
              icon: Icons.featured_play_list,
              child: Column(
                children: [
                  _buildFeatureItem(
                    'Koleksi Ikan',
                    'Katalog lengkap berbagai jenis ikan yang ada di kolam',
                    Icons.set_meal,
                  ),
                  _buildFeatureItem(
                    'Scan Ikan',
                    'Identifikasi jenis ikan melalui kamera dan dapatkan info menarik dengan teknologi AI',
                    Icons.camera_alt,
                  ),
                  _buildFeatureItem(
                    'Informasi Tiket',
                    'Harga tiket terupdate dan paket pemancingan',
                    Icons.confirmation_number,
                  ),
                  _buildFeatureItem(
                    'Profil Pemancingan',
                    'Informasi lengkap tentang fasilitas dan layanan kolam',
                    Icons.business,
                  ),
                  _buildFeatureItem(
                    'Tips Memancing',
                    'Panduan dan teknik memancing untuk berbagai jenis ikan',
                    Icons.tips_and_updates,
                  ),
                  _buildFeatureItem(
                    'Resep Masakan',
                    'Cara mengolah hasil tangkapan menjadi masakan lezat',
                    Icons.restaurant_menu,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.paddingLarge),
            _buildSection(
              title: 'Tim Pengembangan',
              icon: Icons.people,
              child: Column(
                children: [
                  DeveloperCard(
                    name: 'Ryan Rahman',
                    role: 'Lead Developer & AI Engineer',
                    email: 'rahmanryan1004@gmail.com',
                    university:
                        'Universitas Bina Sarana Informatika - Fakultas Teknik & Informatika',
                    skills: [
                      'Mobile Development',
                      'Machine Learning',
                      'UI/UX Design'
                    ],
                    imageUrl: 'assets/images/developer/ryan.jpg',
                  ),
                  const SizedBox(height: AppDimensions.paddingLarge),
                  DeveloperCard(
                    name: 'Sherly Maharani',
                    role: 'Content Writer & Designer',
                    email: 'sherlymaharani28@gmail.com',
                    university:
                        'Universitas Bina Sarana Informatika - Fakultas Teknik & Informatika',
                    skills: [
                      'Content Creation',
                      'Visual Design',
                      'UI/UX Research'
                    ],
                    imageUrl: 'assets/images/developer/sherly2.jpg',
                  ),
                  const SizedBox(height: AppDimensions.paddingLarge),
                  DeveloperCard(
                    name: 'Maria Igniosa Toni',
                    role: 'Dataset Specialist',
                    email: 'Mariaikini9@gmail.com',
                    university:
                        'Universitas Bina Sarana Informatika - Fakultas Teknik & Informatika',
                    skills: [
                      'Data Collection',
                      'Image Processing',
                      'Research Analysis'
                    ],
                    imageUrl: 'assets/images/developer/iknigaming.jpg',
                  ),
                  const SizedBox(height: AppDimensions.paddingLarge),
                  DeveloperCard(
                    name: 'Syafiq Hidayatullah',
                    role: 'AI Engineer',
                    email: 'syafiqhidayatullah7@gmail.com',
                    university:
                        'Universitas Bina Sarana Informatika - Fakultas Teknik & Informatika',
                    skills: [
                      'Data Collection',
                      'Image Processing',
                      'Research Analysis'
                    ],
                    imageUrl: 'assets/images/developer/syafiq.jpg',
                  ),
                  const SizedBox(height: AppDimensions.paddingLarge),
                  DeveloperCard(
                    name: 'Rifaldi Bagas Permana',
                    role: 'Dataset Specialist',
                    email: 'bagaspermana678@gmail.com',
                    university:
                        'Universitas Bina Sarana Informatika - Fakultas Teknik & Informatika',
                    skills: [
                      'Data Collection',
                      'Image Processing',
                      'Research Analysis'
                    ],
                    imageUrl: 'assets/images/developer/rifaldi.jpg',
                  ),
                  const SizedBox(height: AppDimensions.paddingLarge),
                  DeveloperCard(
                    name: 'Adinda Gadis',
                    role: 'Content Creator',
                    email: 'adindagadisgadis@gmail.com',
                    university:
                        'Universitas Bina Sarana Informatika - Fakultas Teknik & Informatika',
                    skills: [
                      'Content Creation',
                      'Data Collection',
                      'Research Analysis'
                    ],
                    imageUrl: 'assets/images/developer/dinda.jpg',
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.paddingLarge),
            _buildSection(
              title: 'Informasi Aplikasi',
              icon: Icons.info,
              child: Column(
                children: [
                  _buildInfoItem('Versi', '1.0.0'),
                  _buildInfoItem('Dibangun dengan', 'Flutter 3.35.4'),
                  _buildInfoItem('Status', 'Development'),
                  _buildInfoItem('Update Terakhir', 'Desember 2025'),
                  _buildInfoItem('Teknologi AI', 'MobileNetV2'),
                  _buildInfoItem('Platform', 'Android'),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.paddingLarge),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppDimensions.paddingLarge),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
                image: const DecorationImage(
                  image: AssetImage('assets/images/content/empang4.jpg'),
                  fit: BoxFit.cover,
                  opacity: 0.4,
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.anchor,
                    size: AppDimensions.iconSizeXLarge,
                    color: AppColors.primary,
                  ),
                  const SizedBox(height: AppDimensions.paddingDefault),
                  Text(
                    'MJ AnglerVision',
                    style: AppTypography.h2
                        .copyWith(color: const Color.fromARGB(255, 0, 0, 0)),
                  ),
                  const SizedBox(height: AppDimensions.paddingSmall),
                  Text(
                    'Menggabungkan Hobi dengan Teknologi ',
                    style: AppTypography.body.copyWith(
                        color: const Color.fromARGB(255, 0, 0, 0),
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w600),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomFooter(currentPage: '/about'),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              color: AppColors.primary,
              size: AppDimensions.iconSizeMedium,
            ),
            const SizedBox(width: AppDimensions.paddingDefault),
            Text(
              title,
              style: AppTypography.h1,
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.paddingLarge),
        child,
      ],
    );
  }

  Widget _buildFeatureItem(String title, String description, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.paddingDefault),
      padding: const EdgeInsets.all(AppDimensions.paddingDefault),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.paddingDefault),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
              size: AppDimensions.iconSizeMedium,
            ),
          ),
          const SizedBox(width: AppDimensions.paddingDefault),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.body.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppDimensions.paddingSmall),
                Text(
                  description,
                  style: AppTypography.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.paddingDefault),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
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
              style: AppTypography.body.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
