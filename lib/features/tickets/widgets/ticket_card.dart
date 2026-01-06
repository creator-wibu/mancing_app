import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/typography.dart';

class TicketCard extends StatelessWidget {
  final String category;
  final String price;

  const TicketCard({
    super.key,
    required this.category,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: AppColors.border.withOpacity(0.3),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category,
                    style: AppTypography.body.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _getCategoryDescription(category),
                    style: AppTypography.caption.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary,
                    AppColors.secondary,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                price,
                style: AppTypography.body.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getCategoryDescription(String category) {
    switch (category) {
      case 'Harian (Senin-Jumat)':
        return 'Mancing Sesi Pagi-Sore';
      case 'Lomba (Sabtu)':
        return 'Lomba Mancing Berhadiah dengan Jackpot Ikan Babon Sesi Pagi-Sore';
      case 'Lomba (Minggu)':
        return 'Lomba Mancing Berhadiah dengan Jackpot Ikan Babon Sesi Pagi-Sore';
      case 'Paket Malam (Senin-Jumat)':
        return 'Mancing Sesi Malam';
      case 'Lomba Malam (Sabtu)':
        return 'Lomba Mancing Berhadiah dengan Jackpot Ikan Babon Sesi Pagi-Sore';
      case 'Lomba Malam (Minggu)':
        return 'Lomba Mancing Berhadiah dengan Jackpot Ikan Babon Sesi Pagi-Sore';
      case 'Tiket Masuk':
        return 'Biaya masuk kolam kiloan';
      case 'Ikan Mas':
        return 'Per kilogram';
      case 'Ikan Nila':
        return 'Per kilogram';
      case 'Ikan Gurame':
        return 'Per kilogram';
      case 'Ikan Bawal':
        return 'Per kilogram';
      case 'Ikan Patin':
        return 'Per kilogram';
      case 'Ikan Mujair':
        return 'Per kilogram';
      default:
        return '';
    }
  }
}
