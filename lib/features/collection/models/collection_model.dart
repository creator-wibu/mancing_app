class CollectionItem {
  final String id;
  final String title;
  final String scientificName;
  final String description;
  final List<String> categories;
  final List<String> images;
  final String size;
  final String habitat;
  final String difficulty;

  const CollectionItem({
    required this.id,
    required this.title,
    required this.scientificName,
    required this.description,
    required this.categories,
    required this.images,
    required this.size,
    required this.habitat,
    required this.difficulty,
  });

  // Method untuk mendapatkan CollectionItem dari label TensorFlow - SUDAH DIPERBAIKI
  static CollectionItem? getCollectionFromLabel(String label) {
    try {
      // PERBAIKAN: Mapping yang sesuai dengan ikan_labels.txt
      final labelToIdMap = {
        'unknown': '0',
        'mas': '1',
        'nila': '2',
        'gurame': '3',
        'bawal': '4',
        'patin': '5',
        'mujaer': '6',
      };

      String collectionId = labelToIdMap[label] ?? '0'; // Default ke unknown

      print('🔍 TensorFlow Mapping: "$label" -> id "$collectionId"');

      // Jika unknown, return null agar muncul popup di scan_page
      if (collectionId == '0') {
        print('🎯 Unknown fish detected - will show popup instead of redirect');
        return null;
      }

      var result = sampleData.firstWhere(
        (item) => item.id == collectionId,
        orElse: () => sampleData.first, // Fallback ke item pertama
      );

      print('🎯 Selected collection: ${result.title} (id: ${result.id})');
      return result;
    } catch (e) {
      print('❌ Error getting collection from label "$label": $e');
      return null; // Return null untuk trigger popup
    }
  }

  // Sample data untuk ikan - TIDAK PERLU UNKNOWN COLLECTION
  static List<CollectionItem> get sampleData => [
        CollectionItem(
          id: '1',
          title: 'Ikan Mas',
          scientificName: 'Cyprinus carpio',
          description:
              'Ikan mas memiliki rekam jejak panjang dalam budidaya Asia sejak era pertanian kuno. Spesies ini menyebar melalui jalur perdagangan dan menjadi ikan konsumsi sekaligus target pemancingan yang paling umum. Tubuhnya memanjang dengan sisik emas yang padat, gerakannya responsif terhadap perubahan arus, dan pola makannya oportunistik. Ikan mas memanfaatkan area perairan tenang seperti kolam, danau dangkal, atau sungai berarus lambat yang memiliki dasar lumpur dan banyak organisme kecil. Ketika mencari makan, ia menyisir dasar dan merespons pakan beraroma lembut. Metode penangkapan yang stabil memakai pelampung atau dasaran. Umpan yang konsisten bekerja adalah pelet, roti, jagung, atau adonan berbahan tepung dengan sedikit penguat aroma.',
          categories: ['Ikan Air Tawar', 'Ikan Konsumsi'],
          images: ['assets/images/ikan/mas.jpeg'],
          size: '20-40 cm',
          habitat: 'Kolam, Sungai, Danau',
          difficulty: 'Mudah',
        ),
        CollectionItem(
          id: '2',
          title: 'Ikan Nila',
          scientificName: 'Oreochromis niloticus',
          description:
              'Nila merah merupakan hasil persilangan genetis dari nila hitam yang kemudian menjadi varietas budidaya bernilai tinggi. Warna tubuhnya merah-oranye, sisiknya rapat, dan pola makannya omnivor dengan kecenderungan mencicipi apa pun yang mudah diakses. Ia memanfaatkan perairan hangat dengan kedalaman dangkal hingga menengah, termasuk kolam budidaya, sungai arus pelan, atau danau tepi. Ketika mencari makan, nila merah berkumpul di area yang memiliki suplai pakan atau vegetasi. Teknik memancing yang stabil adalah pelampung atau dasaran ringan. Umpan yang relevan mencakup pelet, lumut halus, cacing tanah, dedaunan air muda, atau adonan lembut.',
          categories: ['Ikan Air Tawar', 'Ikan Konsumsi'],
          images: ['assets/images/ikan/nila2.jpeg'],
          size: '15-30 cm',
          habitat: 'Kolam, Sungai',
          difficulty: 'Mudah',
        ),
        CollectionItem(
          id: '3',
          title: 'Ikan Gurame',
          scientificName: 'Osphronemus goramy',
          description:
              'Gurame merupakan ikan asli Asia Tenggara yang telah lama menjadi bagian dari kuliner dan budidaya lokal. Tubuhnya lebar, bersisik tebal, dan gerakannya cenderung hati-hati. Gurame memanfaatkan wilayah perairan tenang seperti kolam, rawa jernih, atau danau kecil dengan banyak tanaman air. Ia lebih sering memetik makanan dari tumbuhan, namun tetap mau mengambil serangga atau pellet aromatik. Karena sifatnya yang waspada, pemancing perlu menjaga rangkaian tetap halus dan minim gangguan air. Pelampung kecil atau rangkaian gantung efektif. Umpan yang sesuai berupa daun singkong muda, daun pepaya muda, ulat, cacing, atau pelet wangi yang cepat melunak.',
          categories: ['Ikan Air Tawar', 'Ikan Konsumsi'],
          images: ['assets/images/ikan/gurame.jpeg'],
          size: '40-60 cm',
          habitat: 'Kolam, Rawa',
          difficulty: 'Sedang',
        ),
        CollectionItem(
          id: '4',
          title: 'Ikan Bawal',
          scientificName: 'Colossoma macropomum',
          description:
              'Bawal air tawar berakar dari famili ikan Amerika Selatan yang kemudian dibudidayakan lintas negara untuk konsumsi. Bentuk tubuhnya pipih dan lebar menyerupai cakram sehingga mampu bergerak cepat dan agresif. Rahangnya kuat, dengan respons makan yang eksplosif terutama di kolam luas yang memiliki oksigen stabil. Titik favoritnya berada di area kolam dalam, tepian waduk, atau perairan yang mendapat aliran pakan alami. Kebiasaan makannya yang rakus menuntut rangkaian pancing kokoh. Teknik dasaran atau pelampung berat efektif untuk menahan gerakan kuat bawal. Umpan yang tepat berupa pelet protein tinggi, potongan ikan kecil, jangkrik, atau serangga besar. Waspada pada gigi ikan ini ketika melepas mata kail, karena bisa melukai jari jika tergigit.',
          categories: ['Ikan Air Tawar', 'Ikan Konsumsi'],
          images: ['assets/images/ikan/bawal.jpeg'],
          size: '25-45 cm',
          habitat: 'Kolam, Sungai',
          difficulty: 'Sedang',
        ),
        CollectionItem(
          id: '5',
          title: 'Ikan Patin',
          scientificName: 'Pangasius pangasius',
          description:
              'Patin berasal dari sungai besar Asia Tenggara dan termasuk kelompok lele-lelean dengan ciri tubuh memanjang serta kulit licin tanpa sisik. Spesies ini aktif di malam hari dan cenderung menetap di area dalam, lubuk, atau bagian sungai yang arusnya moderat. Patin mengandalkan penciuman kuat untuk menemukan makanannya sehingga aroma menjadi faktor utama. Habitat favoritnya di kolam pun berada pada area yang teduh dan dalam. \nTeknik memancing yang paling konsisten adalah dasaran memakai pemberat stabil. Umpan yang bekerja baik berupa pelet fermentasi, roti dengan campuran aroma kuat, usus ayam, atau potongan ikan kecil. Hati-hati dengan sirip ikan ini, karena kuat dan tajam sehingga bisa melukai ketika salah posisi memegangnya.',
          categories: ['Ikan Air Tawar', 'Ikan Konsumsi'],
          images: ['assets/images/ikan/patin.png'],
          size: '30-50 cm',
          habitat: 'Sungai, Danau, Kolam',
          difficulty: 'Mudah',
        ),
        CollectionItem(
          id: '6',
          title: 'Ikan Mujair',
          scientificName: 'Oreochromis Mossambicus',
          description:
              'Mujair dikenal sejak penemuannya di Indonesia pada awal abad ke-20 dan berkembang cepat karena ketahanannya. Tubuhnya mirip nila namun lebih kecil, dengan warna abu kehitaman dan sikap makan oportunistik. Habitat pilihannya meliputi kolam dangkal, rawa air hangat, saluran irigasi, hingga tepi danau. Ia aktif mengumpulkan lumut, plankton, dan organisme kecil yang menempel di bebatuan dan tanaman air. Pemancing dapat memanfaatkan pola makan tersebut dengan peralatan ringan. Metode pelampung kecil cukup stabil. Umpan yang efektif berupa lumut alami, remah pelet, cacing kecil, atau adonan encer yang mudah menyebar di air.',
          categories: ['Ikan Air Tawar', 'Ikan Konsumsi'],
          images: ['assets/images/ikan/mujair.jpeg'],
          size: '15-30 cm',
          habitat: 'Kolam, Sungai, Rawa',
          difficulty: 'Mudah',
        ),
      ];
}
