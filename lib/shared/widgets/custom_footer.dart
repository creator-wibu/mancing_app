import 'package:flutter/material.dart';
import '../../features/about/pages/about_page.dart';
import '/features/home/pages/home_page.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';
import '../../core/constants/typography.dart';

class CustomFooter extends StatelessWidget {
  final String currentPage;

  const CustomFooter({super.key, required this.currentPage});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          height: AppDimensions.navigationBarHeight,
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.marginStandard,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildFooterItem(
                  context, Icons.home, 'Beranda', '/', currentPage),
              _buildFooterItem(
                  context, Icons.info, 'Tentang', '/about', currentPage),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooterItem(BuildContext context, IconData icon, String label,
      String route, String currentRoute) {
    final isActive = currentRoute == route;

    return GestureDetector(
      onTap: () {
        if (currentRoute != route) {
          // PERBAIKAN: Gunakan pushReplacement untuk menghindari stack menumpuk
          if (route == '/') {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const HomePage()),
              (route) => false,
            );
          } else {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => _getPageForRoute(route)),
            );
          }
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? AppColors.primary : AppColors.textSecondary,
            size: AppDimensions.iconSizeMedium,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTypography.caption.copyWith(
              color: isActive ? AppColors.primary : AppColors.textSecondary,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  // Helper method untuk mendapatkan halaman berdasarkan route
  Widget _getPageForRoute(String route) {
    switch (route) {
      case '/':
        return const HomePage();
      case '/about':
        return const AboutPage();
      default:
        return const HomePage();
    }
  }
}
