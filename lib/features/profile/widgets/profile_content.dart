import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/dimensions.dart';
import '../../../core/constants/typography.dart';

class ProfileContent extends StatelessWidget {
  const ProfileContent({super.key});

  // Fungsi untuk membuka Google Maps
  void _launchGoogleMaps() async {
    const url = 'https://maps.app.goo.gl/H9QXjaqRyZvPADwaA';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      print('Could not launch $url');
    }
  }

  // Fungsi untuk melakukan panggilan telepon
  void _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (!await launchUrl(launchUri)) {
      throw Exception('Could not launch $launchUri');
    }
  }

  // Fungsi untuk membuka WhatsApp
  void _openWhatsApp() async {
    const phone = '6281210999969';
    const text = 'Halo mas, infokan tiket mancing hari ini';
    final url = 'https://wa.me/$phone?text=${Uri.encodeFull(text)}';

    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      print('Could not launch WhatsApp: $url');
      const fallbackUrl = 'https://api.whatsapp.com/send?phone=$phone';
      if (await canLaunchUrl(Uri.parse(fallbackUrl))) {
        await launchUrl(Uri.parse(fallbackUrl));
      }
    }
  }

  // FUNGSI TIKTOK YANG DIPERBAIKI - Menerima BuildContext sebagai parameter
  void _openTikTok(BuildContext context) async {
    try {
      const username = 'pemancingan_mj';

      print('Mencoba membuka TikTok untuk akun: $username');

      // URL schemes yang akan dicoba (prioritas tinggi ke rendah)
      final urlSchemes = [
        'tiktok://user?username=@$username',
        'tiktok://@$username',
        'tiktok://user?screen_name=$username',
        'tiktok://www.tiktok.com/@$username',
      ];

      bool success = false;

      // Coba semua URL scheme untuk aplikasi TikTok
      for (final scheme in urlSchemes) {
        try {
          final uri = Uri.parse(scheme);
          if (await canLaunchUrl(uri)) {
            print('Berhasil membuka TikTok dengan scheme: $scheme');
            await launchUrl(
              uri,
              mode: LaunchMode.externalApplication,
            );
            success = true;
            break;
          }
        } catch (e) {
          print('Gagal dengan scheme $scheme: $e');
          continue;
        }
      }

      // Jika semua scheme gagal, buka versi web
      if (!success) {
        print('Aplikasi TikTok tidak ditemukan, membuka versi web...');
        const webUrl = 'https://www.tiktok.com/$username';
        final webUri = Uri.parse(webUrl);

        if (await canLaunchUrl(webUri)) {
          await launchUrl(
            webUri,
            mode: LaunchMode.externalApplication,
          );
        } else {
          // Fallback terakhir
          _showTikTokInstallDialog(context);
        }
      }
    } catch (e) {
      print('Error opening TikTok: $e');
      _showTikTokErrorSnackBar(context);
    }
  }

  // Dialog untuk menginstall TikTok
  void _showTikTokInstallDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('TikTok Tidak Ditemukan'),
          content: const Text(
            'Aplikasi TikTok tidak terinstall di perangkat Anda. '
            'Silakan install TikTok terlebih dahulu untuk mengikuti akun kami.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _openTikTokStore(context);
              },
              child: const Text('Install TikTok'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Buka web version sebagai fallback
                _openTikTokWeb(context);
              },
              child: const Text('Buka Web'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Batal'),
            ),
          ],
        );
      },
    );
  }

  // Buka TikTok di app store
  void _openTikTokStore(BuildContext context) async {
    const storeUrls = [
      'https://play.google.com/store/apps/details?id=com.zhiliaoapp.musically',
      'https://apps.apple.com/us/app/tiktok/id835599320',
    ];

    for (final url in storeUrls) {
      try {
        final uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(
            uri,
            mode: LaunchMode.externalApplication,
          );
          break;
        }
      } catch (e) {
        print('Error opening store: $e');
      }
    }
  }

  // Buka TikTok versi web
  void _openTikTokWeb(BuildContext context) async {
    const webUrl = 'https://www.tiktok.com/pemancingan_mj';
    final uri = Uri.parse(webUrl);

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  // Snackbar error TikTok
  void _showTikTokErrorSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Gagal membuka TikTok'),
        backgroundColor: Colors.red,
        action: SnackBarAction(
          label: 'Coba Lagi',
          onPressed: () => _openTikTok(context),
        ),
      ),
    );
  }

  // Fungsi untuk menampilkan snackbar error umum

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header dengan Gambar Kolam
        Container(
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
            image: const DecorationImage(
              image: AssetImage('assets/images/content/empang1.jpg'),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withOpacity(0.7),
                  Colors.transparent,
                ],
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.anchor,
                      size: 40,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.paddingDefault),
                  Text(
                    'Pemancingan Muara Jaya',
                    style: AppTypography.h1.copyWith(
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppDimensions.paddingSmall),
                  Text(
                    'Tempatnya Para Pemancing Sejati',
                    style: AppTypography.body.copyWith(
                      color: Colors.white.withOpacity(0.9),
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: AppDimensions.paddingLarge),

        // Deskripsi Usaha
        Card(
          elevation: AppDimensions.cardElevation,
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingLarge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.business,
                      color: AppColors.primary,
                      size: AppDimensions.iconSizeMedium,
                    ),
                    const SizedBox(width: AppDimensions.paddingDefault),
                    Text(
                      'Tentang Kami',
                      style: AppTypography.h2,
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.paddingDefault),
                Text(
                  'Kolam Pemancingan Muara Jaya adalah destinasi memancing premium yang menghadirkan pengalaman memancing yang tak terlupakan. '
                  'Dengan suasana alam yang asri dan fasilitas yang nyaman, kami menyediakan berbagai jenis ikan air tawar berkualitas untuk dinikmati oleh para penggemar memancing dari berbagai kalangan.\n\n'
                  'Didirikan sejak 2010, kami telah menjadi tempat favorit bagi komunitas pemancing dengan konsep "back to nature" yang menenangkan. '
                  'Kolam kami dikelola secara profesional dengan menjaga kualitas air dan kesehatan ikan secara berkala.',
                  style: AppTypography.body,
                  textAlign: TextAlign.justify,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: AppDimensions.paddingLarge),

        // Fasilitas
        Card(
          elevation: AppDimensions.cardElevation,
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingLarge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.emoji_food_beverage,
                      color: AppColors.primary,
                      size: AppDimensions.iconSizeMedium,
                    ),
                    const SizedBox(width: AppDimensions.paddingDefault),
                    Text(
                      'Fasilitas',
                      style: AppTypography.h2,
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.paddingDefault),
                _buildFacilityItem('Area Memancing Nyaman',
                    'Gazebo dan kursi khusus pemancing'),
                _buildFacilityItem(
                    'Kantin', 'Menjual kopi,minuman segar, dan makanan ringan'),
                _buildFacilityItem(
                    'Area Parkir Luas', 'Parkir aman untuk mobil dan motor'),
                _buildFacilityItem('Toko Piranti Pancing',
                    'Joran, umpan, dan aksesoris memancing'),
                _buildFacilityItem(
                    'Mushola', 'Fasilitas ibadah bagi para pemancing'),
              ],
            ),
          ),
        ),

        const SizedBox(height: AppDimensions.paddingLarge),

        // Lokasi
        Card(
          elevation: AppDimensions.cardElevation,
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingLarge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      color: AppColors.primary,
                      size: AppDimensions.iconSizeMedium,
                    ),
                    const SizedBox(width: AppDimensions.paddingDefault),
                    Text(
                      'Lokasi & Jam Operasional',
                      style: AppTypography.h2,
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.paddingDefault),
                _buildInfoItem('Alamat',
                    'Jl. Pagelarang 1 / Pojok. Kel. Bambu Apus, Cipayung, RT.8/RW.3, Lubang Buaya, Kec. Cipayung, Kota Jakarta Timur, Daerah Khusus Ibukota Jakarta 13810'),
                _buildInfoItem('Buka', 'Setiap Hari'),
                _buildInfoItem('Jam Operasional', '06:00 - 24:00 WIB'),
                const SizedBox(height: AppDimensions.paddingDefault),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _launchGoogleMaps,
                    icon: const Icon(Icons.directions, color: Colors.white),
                    label: const Text('Buka di Google Maps',
                        style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: AppDimensions.paddingLarge),

        // Kontak - PERBAIKAN: Pass context ke fungsi TikTok
        Card(
          elevation: AppDimensions.cardElevation,
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingLarge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.contact_phone,
                      color: AppColors.primary,
                      size: AppDimensions.iconSizeMedium,
                    ),
                    const SizedBox(width: AppDimensions.paddingDefault),
                    Text(
                      'Kontak & Informasi',
                      style: AppTypography.h2,
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.paddingDefault),
                _buildContactItem(context, 'WhatsApp', '081210999969',
                    Icons.chat, _openWhatsApp),
                _buildContactItem(
                    context,
                    'Tiktok',
                    'pemancingan_mj',
                    Icons.music_note,
                    () => _openTikTok(context)), // PERBAIKAN: Pass context
                const SizedBox(height: AppDimensions.paddingDefault),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _makePhoneCall('+6281210999969'),
                        icon: const Icon(Icons.phone,
                            color: Colors.white, size: 18),
                        label: const Text('Telepon',
                            style:
                                TextStyle(fontSize: 14, color: Colors.white)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.success,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _openWhatsApp,
                        icon: const Icon(Icons.chat,
                            color: Colors.white, size: 18),
                        label: const Text('WhatsApp',
                            style:
                                TextStyle(fontSize: 14, color: Colors.white)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.accent,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                      ),
                    ),
                  ],
                ),
                // Tombol TikTok tambahan
                const SizedBox(height: AppDimensions.paddingDefault),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () =>
                        _openTikTok(context), // PERBAIKAN: Pass context
                    icon: const Icon(Icons.video_library,
                        color: Colors.white, size: 18),
                    label: const Text('Follow di TikTok',
                        style: TextStyle(fontSize: 14, color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: AppDimensions.paddingLarge),

        // Jenis Ikan
        Card(
          elevation: AppDimensions.cardElevation,
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingLarge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.set_meal,
                      color: AppColors.primary,
                      size: AppDimensions.iconSizeMedium,
                    ),
                    const SizedBox(width: AppDimensions.paddingDefault),
                    Text(
                      'Jenis Ikan yang Tersedia',
                      style: AppTypography.h2,
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.paddingDefault),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildFishChip('Ikan Mas'),
                    _buildFishChip('Ikan Nila'),
                    _buildFishChip('Ikan Gurame'),
                    _buildFishChip('Ikan Bawal'),
                    _buildFishChip('Ikan Patin'),
                    _buildFishChip('Ikan Mujair'),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: AppDimensions.paddingLarge),
      ],
    );
  }

  Widget _buildFacilityItem(String facility, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.paddingDefault),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle,
            color: AppColors.success,
            size: 20,
          ),
          const SizedBox(width: AppDimensions.paddingDefault),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  facility,
                  style: AppTypography.body.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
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

  Widget _buildContactItem(BuildContext context, String type, String contact,
      IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppDimensions.paddingDefault),
        child: Row(
          children: [
            Icon(
              icon,
              color: AppColors.primary,
              size: 20,
            ),
            const SizedBox(width: AppDimensions.paddingDefault),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    type,
                    style: AppTypography.body.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    contact,
                    style: AppTypography.body.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: AppColors.textSecondary,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFishChip(String fishName) {
    return Chip(
      label: Text(
        fishName,
        style: AppTypography.caption.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      backgroundColor: AppColors.secondary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
