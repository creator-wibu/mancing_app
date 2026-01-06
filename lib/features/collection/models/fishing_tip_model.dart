class FishingTip {
  final String id;
  final String fishType;
  final String title;
  final String description;
  final String icon;
  final String category;

  const FishingTip({
    required this.id,
    required this.fishType,
    required this.title,
    required this.description,
    required this.icon,
    required this.category,
  });

  // Data tips memancing untuk semua jenis ikan
  static final List<FishingTip> allTips = [
    // Tips Ikan Mas
    FishingTip(
      id: '1',
      fishType: 'Ikan Mas',
      title: 'Waktu Terbaik',
      description: 'Pagi hari (05:00-08:00) dan sore hari (16:00-18:00)',
      icon: 'access_time',
      category: 'Waktu',
    ),
    FishingTip(
      id: '2',
      fishType: 'Ikan Mas',
      title: 'Umpan Alami',
      description: 'Cacing tanah, jagung manis, Kroto',
      icon: 'restaurant',
      category: 'Umpan',
    ),
    FishingTip(
      id: '3',
      fishType: 'Ikan Mas',
      title: 'Umpan Racikan',
      description:
          'Campuran pelet jitu halus, deho, wafer keju, perangsang ikan merek Target, dan pengeras umpan merk Kinoy, aduk semuanya dengan sedikit air panas  ',
      icon: 'restaurant',
      category: 'Umpan',
    ),
    FishingTip(
      id: '4',
      fishType: 'Ikan Mas',
      title: 'Teknik Memancing',
      description:
          'Gunakan teknik pelampung setengah gantung dari dasar kolam, sesuaikan dengan kedalaman',
      icon: 'architecture',
      category: 'Teknik',
    ),
    FishingTip(
      id: '5',
      fishType: 'Ikan Mas',
      title: 'Lokasi Ideal',
      description: 'Area dengan tumbuhan air dan kedalaman 1-2 meter',
      icon: 'location_on',
      category: 'Lokasi',
    ),

    // Tips Ikan Nila
    FishingTip(
      id: '6',
      fishType: 'Ikan Nila',
      title: 'Waktu Terbaik',
      description:
          'Pagi sekitar (pukul 05.00–09.00) dan sore (pukul 15.00–18.00)',
      icon: 'access_time',
      category: 'Waktu',
    ),
    FishingTip(
      id: '7',
      fishType: 'Ikan Nila',
      title: 'Umpan Alami',
      description: 'Cacing, lumut, dan udang kecil',
      icon: 'restaurant',
      category: 'Umpan',
    ),
    FishingTip(
      id: '8',
      fishType: 'Ikan Nila',
      title: 'Umpan Racikan',
      description:
          'Campuran pelet halus, terasi, mentega, protein udang merek Crafish dan pengeras umpan merk Kinoy, aduk semuanya hingga tekstur padat.',
      icon: 'restaurant',
      category: 'Umpan',
    ),
    FishingTip(
      id: '9',
      fishType: 'Ikan Nila',
      title: 'Teknik Memancing',
      description:
          'Teknik pelampung menggantung, jarak pelampung ke kail kurang lebih 8cm',
      icon: 'architecture',
      category: 'Teknik',
    ),
    FishingTip(
      id: '10',
      fishType: 'Ikan Nila',
      title: 'Lokasi Ideal',
      description:
          'Area tepi kolam yang berlumut, biasanya ikan muncul di permukaan kolam',
      icon: 'location_on',
      category: 'Lokasi',
    ),

    // Tips Ikan Gurame
    FishingTip(
      id: '11',
      fishType: 'Ikan Gurame',
      title: 'Waktu Terbaik',
      description: 'Pagi hari (06:00-09:00) dan senja (17:00-19:00)',
      icon: 'access_time',
      category: 'Waktu',
    ),
    FishingTip(
      id: '12',
      fishType: 'Ikan Gurame',
      title: 'Umpan Alami',
      description: 'Pelepah pisang, daun talas, cacing',
      icon: 'restaurant',
      category: 'Umpan',
    ),
    FishingTip(
      id: '13',
      fishType: 'Ikan Gurame',
      title: 'Umpan Racikan',
      description:
          'Pelet besar dengan aroma tumbuhan atau pelet dengan campuran madu/vanili',
      icon: 'restaurant',
      category: 'Umpan',
    ),
    FishingTip(
      id: '14',
      fishType: 'Ikan Gurame',
      title: 'Teknik Memancing',
      description: 'Teknik dasaran dengan senar kuat, siap tarikan kuat',
      icon: 'architecture',
      category: 'Teknik',
    ),
    FishingTip(
      id: '15',
      fishType: 'Ikan Gurame',
      title: 'Lokasi Ideal',
      description:
          'Area dengan kadar oksigen tinggi biasanya dekat pancuran air dan posisi berada di tengah hingga dasar kolam',
      icon: 'location_on',
      category: 'Lokasi',
    ),

    // Tips Ikan Mujair
    FishingTip(
      id: '16',
      fishType: 'Ikan Mujair',
      title: 'Waktu Terbaik',
      description: 'Sepanjang hari, terutama pagi dan sore',
      icon: 'access_time',
      category: 'Waktu',
    ),
    FishingTip(
      id: '17',
      fishType: 'Ikan Mujair',
      title: 'Umpan Alami',
      description: 'Cacing, lumut halus ',
      icon: 'restaurant',
      category: 'Umpan',
    ),
    FishingTip(
      id: '18',
      fishType: 'Ikan Mujair',
      title: 'Umpan Racikan',
      description: 'Campuran beras menir dan pelet',
      icon: 'restaurant',
      category: 'Umpan',
    ),
    FishingTip(
      id: '19',
      fishType: 'Ikan Mujair',
      title: 'Teknik Memancing',
      description:
          'Teknik pelampung gantung karena ikan ini sering berada di tengah kolam',
      icon: 'architecture',
      category: 'Teknik',
    ),
    FishingTip(
      id: '20',
      fishType: 'Ikan Mujair',
      title: 'Lokasi Ideal',
      description: 'Area pinggir kolam dengan lumut, posisi di tengah kolam',
      icon: 'location_on',
      category: 'Lokasi',
    ),

    // Tips Ikan Bawal
    FishingTip(
      id: '21',
      fishType: 'Ikan Bawal',
      title: 'Waktu Terbaik',
      description: 'Sepanjang hari, terutama pagi dan sore',
      icon: 'access_time',
      category: 'Waktu',
    ),
    FishingTip(
      id: '22',
      fishType: 'Ikan Bawal',
      title: 'Umpan Alami',
      description: 'Cacing, tempe, kacang tanah',
      icon: 'restaurant',
      category: 'Umpan',
    ),
    FishingTip(
      id: '23',
      fishType: 'Ikan Bawal',
      title: 'Umpan Racikan',
      description:
          'Tempe yang dipotong dadu lalu masukkan ke campuran telur, santan kara, dan susu dancow putih ',
      icon: 'restaurant',
      category: 'Umpan',
    ),
    FishingTip(
      id: '24',
      fishType: 'Ikan Bawal',
      title: 'Teknik Memancing',
      description:
          'Teknik dasaran menggunakan timah agar umpan turun ke dasar kolam, cari titik kumpulnya karena ikan ini merupakan ikan koloni',
      icon: 'architecture',
      category: 'Teknik',
    ),
    FishingTip(
      id: '25',
      fishType: 'Ikan Bawal',
      title: 'Lokasi Ideal',
      description: 'Area dengan arus lambat dan tenang',
      icon: 'location_on',
      category: 'Lokasi',
    ),

    // Tips Ikan Patin
    FishingTip(
      id: '26 ',
      fishType: 'Ikan Patin',
      title: 'Waktu Terbaik',
      description: 'Malam hari (19:00-23:00) dan dini hari (03:00-05:00)',
      icon: 'access_time',
      category: 'Waktu',
    ),
    FishingTip(
      id: '27',
      fishType: 'Ikan Patin',
      title: 'Umpan Alami',
      description: 'Cacing tanah besar, udang segar, usus ayam',
      icon: 'restaurant',
      category: 'Umpan',
    ),
    FishingTip(
      id: '28',
      fishType: 'Ikan Patin',
      title: 'Umpan Racikan',
      description: 'Roti yang sudah di fermentasi',
      icon: 'restaurant',
      category: 'Umpan',
    ),
    FishingTip(
      id: '29',
      fishType: 'Ikan Patin',
      title: 'Teknik Memancing',
      description: 'Teknik dasaran, gunakan senar kuat karena tarikan keras',
      icon: 'architecture',
      category: 'Teknik',
    ),
    FishingTip(
      id: '30',
      fishType: 'Ikan Patin',
      title: 'Lokasi Ideal',
      description: 'Area dasar yang dalam (3-5 meter) dengan arus sedang',
      icon: 'location_on',
      category: 'Lokasi',
    ),
    FishingTip(
      id: '31',
      fishType: 'Ikan Patin',
      title: 'Tips Tambahan',
      description: 'Gunakan mata pancing besar (size 5-8) karena mulut lebar',
      icon: 'info',
      category: 'Teknik',
    ),

// Tips Perlengkapan untuk Ikan Mas
    FishingTip(
      id: '32',
      fishType: 'Ikan Mas',
      title: 'Senar',
      description:
          'Gunakan senar monofilament 4-8 lbs, fleksibel dan tahan gesekan',
      icon: 'fishing',
      category: 'Perlengkapan',
    ),
    FishingTip(
      id: '33',
      fishType: 'Ikan Mas',
      title: 'Mata Pancing',
      description: 'Size 6-10 untuk ikan mas ukuran sedang, hook yang tajam',
      icon: 'hook',
      category: 'Perlengkapan',
    ),
    FishingTip(
      id: '34',
      fishType: 'Ikan Mas',
      title: 'Joran',
      description:
          'Joran ringan 5-7 feet, action medium-fast untuk sensitivitas',
      icon: 'fishing_rod',
      category: 'Perlengkapan',
    ),

// Tips Perlengkapan untuk Ikan Nila
    FishingTip(
      id: '35',
      fishType: 'Ikan Nila',
      title: 'Senar',
      description: 'Senar 6-10 lbs, kuat karena ikan nila tarikannya keras',
      icon: 'fishing',
      category: 'Perlengkapan',
    ),
    FishingTip(
      id: '36',
      fishType: 'Ikan Nila',
      title: 'Mata Pancing',
      description: 'Size 4-8 dengan mata pancing kecil karena mulutnya kecil',
      icon: 'hook',
      category: 'Perlengkapan',
    ),
    FishingTip(
      id: '37',
      fishType: 'Ikan Nila',
      title: 'Pelampung',
      description: 'Pelampung sensitif untuk deteksi strike yang lembut',
      icon: 'float',
      category: 'Perlengkapan',
    ),

// Tips Perlengkapan untuk Ikan Gurame
    FishingTip(
      id: '38',
      fishType: 'Ikan Gurame',
      title: 'Senar',
      description:
          'Senar kuat 10-15 lbs, ikan gurame besar tarikannya sangat kuat',
      icon: 'fishing',
      category: 'Perlengkapan',
    ),
    FishingTip(
      id: '39',
      fishType: 'Ikan Gurame',
      title: 'Mata Pancing',
      description: 'Size 2-6, hook besar dan kuat untuk mulut lebar gurame',
      icon: 'hook',
      category: 'Perlengkapan',
    ),
    FishingTip(
      id: '40',
      fishType: 'Ikan Gurame',
      title: 'Reel',
      description: 'Reel dengan drag yang smooth untuk menahan tarikan kuat',
      icon: 'reel',
      category: 'Perlengkapan',
    ),

// Tips Perlengkapan untuk Ikan Bawal
    FishingTip(
      id: '41',
      fishType: 'Ikan Bawal',
      title: 'Senar',
      description:
          'Senar 8-12 lbs, sesuaikan dengan ukuran target agar senar tidak putus',
      icon: 'fishing',
      category: 'Perlengkapan',
    ),
    FishingTip(
      id: '42',
      fishType: 'Ikan Bawal',
      title: 'Mata Pancing',
      description:
          'Size 2-4 dengan kawat anti karat, gunakan kawat neklin untuk mengikat mata pancing agar tidak mudah putus ketika digigit oleh ikan',
      icon: 'hook',
      category: 'Perlengkapan',
    ),

// Tips Perlengkapan untuk Ikan Patin
    FishingTip(
      id: '43',
      fishType: 'Ikan Patin',
      title: 'Senar',
      description: 'Senar 15-20 lbs minimal, patin besar bisa mencapai 10kg+',
      icon: 'fishing',
      category: 'Perlengkapan',
    ),
    FishingTip(
      id: '44',
      fishType: 'Ikan Patin',
      title: 'Mata Pancing',
      description: 'Size 2/0-4/0, hook besar dan sangat tajam',
      icon: 'hook',
      category: 'Perlengkapan',
    ),
    FishingTip(
      id: '45',
      fishType: 'Ikan Patin',
      title: 'Joran',
      description: 'Joran heavy action dengan backbone yang kuat',
      icon: 'fishing_rod',
      category: 'Perlengkapan',
    ),

    // Tips Perlengkapan untuk Ikan Mujair
    FishingTip(
      id: '46',
      fishType: 'Ikan Patin',
      title: 'Senar',
      description: 'Senar 8-12 lbs sesaikan dengan ukuran ikan target',
      icon: 'fishing',
      category: 'Perlengkapan',
    ),
    FishingTip(
      id: '47',
      fishType: 'Ikan Mujair',
      title: 'Mata Pancing',
      description: 'Size 0-2, hook kecil namun sensitif pada gerakan ikan',
      icon: 'hook',
      category: 'Perlengkapan',
    ),
    FishingTip(
      id: '48',
      fishType: 'Ikan Mujair',
      title: 'Joran',
      description:
          'Joran Ultralight hingga light untuk sensasi tarikan yang maksimal',
      icon: 'fishing_rod',
      category: 'Perlengkapan',
    ),
  ];

  // Method untuk mendapatkan tips berdasarkan jenis ikan
  static List<FishingTip> getTipsByFishType(String fishType) {
    return allTips.where((tip) => tip.fishType == fishType).toList();
  }

  // Method untuk mendapatkan tips berdasarkan kategori
  static List<FishingTip> getTipsByCategory(String fishType, String category) {
    return allTips
        .where((tip) => tip.fishType == fishType && tip.category == category)
        .toList();
  }

  // Method untuk mendapatkan semua kategori yang tersedia
  static List<String> getAvailableCategories(String fishType) {
    return allTips
        .where((tip) => tip.fishType == fishType)
        .map((tip) => tip.category)
        .toSet()
        .toList();
  }

  // Method untuk mendapatkan semua jenis ikan yang tersedia
  static List<String> getAvailableFishTypes() {
    return allTips.map((tip) => tip.fishType).toSet().toList();
  }
}
