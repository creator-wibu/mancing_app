import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/typography.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_footer.dart';
import '../widgets/ticket_card.dart';

class TicketsPage extends StatelessWidget {
  const TicketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Harga Tiket & Paket',
        showBackButton: true,
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: TicketsContent(),
      ),
      bottomNavigationBar: const CustomFooter(currentPage: '/tickets'),
    );
  }
}

class TicketsContent extends StatelessWidget {
  const TicketsContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildPondSection(
            title: 'Kolam A',
            icon: Icons.wb_sunny,
            iconColor: AppColors.primary,
            imagePath: 'assets/images/content/empang2.jpg',
            description:
                'Kolam A merupakan kolam utama yang digunakan untuk mancing harian sesi pagi-sore dan lomba saat weekend. Kolam berisi ikan campuran antara ikan Mas, Bawal, Nila, Mujair, Patin, dan Gurame. Terdapat ikan-ikan besar berukuran diatas 3kg yang menjadi jackpot bagi para pemancing. ',
            fishingTime: '06:00 - 16:00 WIB',
            capacity: 'Max 50 orang',
            tickets: [
              TicketData(category: 'Harian (Senin-Jumat)', price: 'Rp65.000'),
              TicketData(category: 'Lomba (Sabtu)', price: 'Rp80.000'),
              TicketData(category: 'Lomba (Minggu)', price: 'Rp110.000'),
            ]),
        const SizedBox(height: 32),

        _buildPondSection(
          title: 'Kolam B',
          icon: Icons.nightlight_round_outlined,
          iconColor: AppColors.accent,
          imagePath: 'assets/images/content/empang3.jpg',
          description:
              'Kolam B merupakan kolam yang digunakan untuk mancing sesi malam, saat weekend kolam ini juga melaksanakan lomba sesi malam. Kolam ini berisi ikan campuran antara ikan Mas, Bawal, Nila, Mujair, Patin, dan Gurame. Di kolam ini juga terdapat ikan berbobot diatas 3kg yang siap menjadi kejutan bagi para pemancing.',
          fishingTime: '19:00 - 24:00 WIB',
          capacity: 'Max 50 orang',
          tickets: [
            TicketData(
                category: 'Paket Malam (Senin-Jumat)', price: 'Rp65.000'),
            TicketData(category: 'Lomba Malam (Sabtu)', price: 'Rp80.000'),
            TicketData(category: 'Lomba Malam (Minggu)', price: 'Rp110.000'),
          ],
        ),
        const SizedBox(height: 32),

        _buildPondSection(
          title: 'Kolam Kiloan',
          icon: Icons.scale,
          iconColor: AppColors.accent2,
          imagePath: 'assets/images/content/empang5.jpg',
          description:
              'Kolam dengan sistem kiloan, hasil tangkapan dibayar per kilogram. Berbagai jenis ikan segar siap untuk dibawa pulang. Tempat memancing juga nyaman karena berbentuk gazebo untuk bersantai bersama keluarga',
          fishingTime: '06:00 - 24:00 WIB',
          capacity: 'Max 25 orang',
          tickets: [
            TicketData(category: 'Tiket Masuk', price: 'Gratis'),
            TicketData(category: 'Ikan Mas', price: 'Rp40.000/kg'),
            TicketData(category: 'Ikan Nila', price: 'Rp40.000/kg'),
            TicketData(category: 'Ikan Patin', price: 'Rp40.000/kg'),
            TicketData(category: 'Ikan Bawal', price: 'Rp40.000/kg'),
            TicketData(category: 'Ikan Mujair', price: 'Rp40.000/kg'),
            TicketData(category: 'Ikan Gurame', price: 'Rp75.000/kg'),
          ],
        ),
        const SizedBox(height: 24),

        // Syarat & Ketentuan
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.rule,
                      color: AppColors.waterDark,
                      size: 24,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Syarat & Ketentuan',
                      style: AppTypography.h3,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildTermItem(
                    'Tiket tidak dapat dikembalikan setelah pembelian'),
                _buildTermItem('Hasil tangkapan di Kolam Kiloan wajib dibeli'),
                _buildTermItem('Dilarang menggunakan alat tangkap listrik'),
                _buildTermItem(
                    'Anak di bawah 12 tahun harus didampingi orang tua'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPondSection({
    required String title,
    required IconData icon,
    required Color iconColor,
    required String imagePath,
    required String description,
    required String fishingTime,
    required String capacity,
    required List<TicketData> tickets,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header dengan Icon
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: AppTypography.h1.copyWith(
                      fontSize: 20,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Gambar Kolam
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: AssetImage(imagePath),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.3),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Deskripsi Kolam
            Text(
              description,
              style: AppTypography.body.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.justify,
            ),

            const SizedBox(height: 16),

            // Info Waktu dan Kapasitas
            Row(
              children: [
                _buildPondInfoItem(
                  Icons.access_time,
                  'Waktu Mancing',
                  fishingTime,
                  AppColors.primary,
                ),
                const SizedBox(width: 16),
                _buildPondInfoItem(
                  Icons.people,
                  'Kapasitas',
                  capacity,
                  AppColors.secondary,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Daftar Harga Tiket
            Text(
              'Harga Tiket:',
              style: AppTypography.h3,
            ),
            const SizedBox(height: 12),
            ...tickets.map((ticket) => TicketCard(
                  category: ticket.category,
                  price: ticket.price,
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildPondInfoItem(
      IconData icon, String title, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: color,
                  size: 16,
                ),
                const SizedBox(width: 4),
                Text(
                  title,
                  style: AppTypography.caption.copyWith(
                    fontWeight: FontWeight.w500,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: AppTypography.bodySmall.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTermItem(String term) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.rectangle,
            size: 6,
            color: AppColors.textSecondary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              term,
              style: AppTypography.body.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TicketData {
  final String category;
  final String price;

  const TicketData({
    required this.category,
    required this.price,
  });
}
