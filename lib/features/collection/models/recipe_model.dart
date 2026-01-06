class Recipe {
  final String id;
  final String fishType;
  final String name;
  final String image;
  final List<String> ingredients;
  final List<String> steps;
  final String cookingTime;
  final String difficulty;
  final int servings;

  const Recipe({
    required this.id,
    required this.fishType,
    required this.name,
    required this.image,
    required this.ingredients,
    required this.steps,
    required this.cookingTime,
    required this.difficulty,
    required this.servings,
  });

  // Data resep untuk semua jenis ikan
  static final List<Recipe> allRecipes = [
    // Resep Ikan Mas
    Recipe(
      id: '1',
      fishType: 'Ikan Mas',
      name: 'Pecak Ikan Mas',
      image: 'assets/images/resep/mas/resep1.jpg',
      cookingTime: '45 menit',
      difficulty: 'Sedang',
      servings: 1,
      ingredients: [
        '1 ekor ikan mas segar (500-700 gram)',
        '1 buah jeruk limo',
        '10 buah cabe merah',
        '10 buah cabe rawit setan',
        '7 siung bawang merah',
        '3 siung bawang putih',
        '1 ruas jahe',
        '1 ruas kencur',
        '4 butir kemiri',
        '1 sachet ketumbar bubuk',
        '1 sachet kunyit bubuk',
        'Minyak goreng'
      ],
      steps: [
        'Marinasi dgn bumbu marinasi desaku bawang putih bubuk,ketumbar bubuk,kunyit bubuk secukupnya minimal 30 menit lalu goreng di minyak panas hingga kering)',
        'Panggang cabe merah, cabe setan, bawang merah, bawang putih, jahe, dan kecur diatas teflon',
        'Ulek bumbu yg sudah di panggang,beri gula,garam,sasa',
        'Berikan 100ml air panas lalu aduk dan berikan perasan jeruk limo',
        'Campurkan ikan mas yang sudah digoreng dan bumbu ulek',
        'Pecak ikan mas siap disajikan'
      ],
    ),
    Recipe(
      id: '2',
      fishType: 'Ikan Mas',
      name: 'Ikan Mas Bumbu Pepes',
      image: 'assets/images/resep/mas/resep2.png',
      cookingTime: '35 menit',
      difficulty: 'Sedang',
      servings: 2,
      ingredients: [
        '2 ekor ikan mas ukuran sedang',
        '2 lembar daun salam',
        '2 lembar daun jeruk',
        '1 sdt kaldu jamur',
        '4 siung bawang merah',
        '3 siung bawang putih',
        '2 butir kemiri',
        '1 ruas kencur',
        '1/2 sdt terasi goreng',
        '5 buah cabe setan',
        '5 buah cabe merah keriting',
        '1/2 potong buah tomat'
            '1/2 sdt gula pasir',
        'Garam secukupnya',
        '300ml air',
        'Minyak goreng secukupnya',
      ],
      steps: [
        'Cuci bersih ikan mas, lumuri dengan sedikit garam. Lalu goreng sebentar.',
        'Haluskan bawang merah,bawang putih, kemiri, kencur, terasi goreng, cabe setan, cabe merah keriting, dan tomat',
        'Panaskan minyak lalu tumis bumbu yang sudah dihaluskan dengan daun salam dan daun jeruk hingga harum',
        'Tambahkan air, aduk rata lalu tambahkan penyedap rasa',
        'Masukkan ikan mas yang sudah digoreng, aduk hingga bumbu meresap ke dalam ikan',
        'Angkat dan ikan mas bumbu pepes siap disajikan'
      ],
    ),

    // Resep Ikan Nila
    Recipe(
      id: '3',
      fishType: 'Ikan Nila',
      name: 'Ikan Nila Saus Asam Manis',
      image: 'assets/images/resep/nila/resep2.png',
      cookingTime: '25 menit',
      difficulty: 'Sedang',
      servings: 2,
      ingredients: [
        '2 ekor ikan nila ukuran sedang',
        '1/2 buah jeruk nipis',
        '3 siung bawang putih',
        '1/2 sdt ketumbar',
        '1/2 buah bawang bombay yang sudah diiris',
        '50 gr nanas, dipotong-potong',
        '3 sdm saus sambal',
        '3 sdm saus tomat',
        '1 sdt air jeruk nipis',
        '1 sdm larutan maizena',
      ],
      steps: [
        'Bersihkan ikan nila, buang insang, empedu, dan sisiknya',
        'Lumuri ikan nila dengan air jeruk nipis, kemudian diamkan selama 10 menit',
        'Haluskan ketumbar, merica, garam, dan bawang putih. Tambahkan air, kemudian lumuri ikan dengan bumbu halus',
        'Panaskan minyak, goreng ikan hingga matang, lalu angkat dan tiriskan',
        'Panaskan minyak, kemudian tumis bawang bombay hingga harum, lalu tambahkan nanas',
        'Masukkan saus tomat dan saus sambal, lalu aduk-aduk. Tambahkan larutan maizena, lalu aduk hingga tercampur rata',
        'Masukkan air jeruk nipis, kemudian aduk-aduk, diamkan hingga matang. Tuang saus di atas ikan goreng',
        'Olahan ikan nila saus asam manis siap dihidangkan'
      ],
    ),
    Recipe(
      id: '4',
      fishType: 'Ikan Nila',
      name: 'Ikan Nila Bakar Jimbaran',
      image: 'assets/images/resep/nila/resep1.png',
      cookingTime: '90 menit',
      difficulty: 'Sedang',
      servings: 2,
      ingredients: [
        '2 ekor ikan nila',
        '8 siung bawang merah',
        '5 siung bawang putih',
        '5 buah cabai merah',
        '3 butir kemiri',
        '2 cm kunyit',
        '2 cm jahe',
        '3 lembar daun jeruk',
        '2 batang serai',
        'Kecap manis, garam, gula secukupnya',
        'Margarin untuk olesan'
      ],
      steps: [
        'Bersihkan ikan, belah bagian perut tidak putus',
        'Haluskan bawang, cabai, kemiri, kunyit, jahe',
        'Tumis bumbu halus dengan daun jeruk dan serai',
        'Tambahkan kecap, garam, gula, masak hingga matang',
        'Lumuri ikan dengan bumbu, diamkan 1 jam di kulkas',
        'Panaskan panggangan, olesi dengan margarin',
        'Bakar ikan sambil dioles bumbu hingga matang',
        'Sajikan dengan sambal matah dan nasi hangat'
      ],
    ),

    // Resep Ikan Gurame
    Recipe(
      id: '5',
      fishType: 'Ikan Gurame',
      name: 'Gurame Bakar',
      image: 'assets/images/resep/gurame/resep1.png',
      cookingTime: '40 menit',
      difficulty: 'Sedang',
      servings: 1,
      ingredients: [
        '1 ekor gurame ukuran besar (470 gram)',
        '1 buah jeruk nipis',
        '3 buah cabe merah keriting',
        '5 siung bawang merah',
        '4 siung bawang putih',
        '1 ruas jahe',
        '1 ruas kunyit',
        '2 butir kemiri',
        '1/4 sdt garam',
      ],
      steps: [
        'Bersihkan ikan gurame lalu bilas, kemudian beri air perasan jeruk nipis. Siapkan bumbu yang akan dihaluskan.',
        'Blender cabe merah, bawang merah, bawang putih, jahe, kunyit, kemiri dan sedikit air, lalu tumis hingga bumbu harum, tambahkan garam dan Kecap Manis.',
        'Aduk rata lalu angkat. Lumuri ikan gurame dengan bumbu yang sudah ditumis, sisakan bumbu tumis sekitar 2 sdm untuk olesan ikan saat dibakar. Simpan ikan di kulkas minimal 1 jam.',
        'Siapkan bumbu olesan, sisa bumbu yang ditumis tadi ditambahkan Kecap Manis Indofood, aduk rata.',
        'Panaskan wajan anti lengket, beri sedikit margarin, masak ikan, jika sudah setengah matang beri bumbu olesan dikedua sisinya.',
        'Masak ikan hingga matang, angkat. Sambal kecap, potong-potong cabe rawit, bawang merah dan tomat, beri Kecap Manis Indofood, aduk rata.',
        'Tambahkan air jeruk limau, aduk rata. Sajikan ikan bakar gurame dengan sambal kecap.',
      ],
    ),

    Recipe(
      id: '5',
      fishType: 'Ikan Gurame',
      name: 'Gurame Goreng Pedas Manis',
      image: 'assets/images/resep/gurame/resep2.png',
      cookingTime: '40 menit',
      difficulty: 'Sedang',
      servings: 2,
      ingredients: [
        '2 ekor gurame besar',
        '1 sdm air jeruk nipis',
        'Kaldu bubuk rasa ikan secukupnya',
        '100 gr tepung maizena',
        '2 siung bawang putih, cincang',
        '1/2 buah bombay, potong kotak',
        '1 buah cabai merah, potong-potong',
        '30 gr wortel, kupas, iris seukuran korek api',
        '1 batang daun bawang iris tebal',
        '3 sdm saus tomat',
        '2 sdm saus tiram',
        '3 sdm saus sambal',
        '1 sdt tepung maizena',
        '175 ml air',
        'Garam, lada bubuk, dan gula pasi secukupnya',
        'Minyak goreng secukupnya'
      ],
      steps: [
        'Lumuri ikan dengan perasan air jeruk lalu balurkan dengan kaldu bubuk rasa ikan lalu diamkan sekitar 10 menit.',
        'Goreng ikan di minyak banyak yang telah dipanaskan hingga seluruh ikan kering dan angkat.',
        'Sementara itu untuk saus nya, tumis bombay.dan bawang putih cincang hingga harum, masukan irisan cabe merah, irisan wortel dan tuang air lalu masak hingga mendidih dan layu.',
        'Masukkan saus tomat, saus tiram dan saus sambal.',
        'Koreksi rasa tambahkan sejumput garam, merica, dan gula pasir. aduk rata, masukan potongan daun bawang lalu tumis hingga mendidih, angkat.',
        'Tata ikan dipiring saji, dan siram ikan gurame dengan saus asam manis di atasnya.',
      ],
    ),
    // Resep Ikan Bawal
    Recipe(
        id: '8',
        fishType: 'Ikan Bawal',
        name: 'Ikan Bawal Goreng Ketumbar',
        image: 'assets/images/resep/bawal/resep1.png',
        cookingTime: '25 menit',
        difficulty: 'Mudah',
        servings: 3,
        ingredients: [
          '3 ekor ikan bawal',
          '1 buah jeruk nipis /1 sdm cuka',
          '1 sdm ketumbar bubuk',
          '2 sdm bumbu marinasi instan',
          '1 sdm bawang putih bubuk',
          '1 sdt garam (secukupnya)',
          'Minyak untuk menggoreng',
        ],
        steps: [
          'Bersihkan ikan, cuci bersih, tambah jeruk dan garam. bilas',
          'Siapkan bumbu marinasi',
          'Marinasi ikan dengan bumbu dan diamkan 15 menit (minimal)',
          'Setelah dimarinasi ikan siap digoreng ',
          'Goreng ikan di minyak panas hingga kekuningan',
          'Angkat dan ikan bawal goreng ketumbar siap disajikan'
        ]),

    Recipe(
      id: '8',
      fishType: 'Ikan Bawal',
      name: 'Bawal Goreng Sambal Dabu-dabu',
      image: 'assets/images/resep/bawal/resep2.jpeg',
      cookingTime: '25 menit',
      difficulty: 'Mudah',
      servings: 2,
      ingredients: [
        '2 ekor ikan bawal',
        '5 buah cabai rawit merah',
        '3 buah tomat ceri',
        '2 siung bawang merah',
        '1 buah jeruk limau',
        '1 sdt terasi bakar (opsional)',
        'Garam dan gula secukupnya',
        'Minyak untuk menggoreng'
      ],
      steps: [
        'Bersihkan ikan bawal, beri garam dan kunyit',
        'Goreng ikan hingga matang dan kering',
        'Iris tipis cabai, tomat, dan bawang merah',
        'Campur dengan air jeruk limau, garam, gula, terasi',
        'Diamkan sambal dabu-dabu 10 menit',
        'Siram sambal di atas ikan goreng',
        'Sajikan dengan nasi hangat'
      ],
    ),
    // Resep Ikan Patin
    Recipe(
      id: '9',
      fishType: 'Ikan Patin',
      name: 'Patin Asam Pedas',
      image: 'assets/images/resep/patin/resep1.jpeg',
      cookingTime: '35 menit',
      difficulty: 'Sedang',
      servings: 1,
      ingredients: [
        '1 ekor ikan patin ukuran besar (500-700 gram)',
        '5 buah cabai merah keriting',
        '10 buah cabai rawit merah',
        '5 siung bawang merah',
        '3 siung bawang putih',
        '2 cm kunyit',
        '2 cm jahe',
        '3 lembar daun jeruk',
        '2 batang serai, memarkan',
        '2 buah tomat, potong wedges',
        '2 buah belimbing wuluh',
        '1 sdm air asam jawa',
        '500 ml air',
        '2 sdm minyak untuk menumis',
        'Garam, gula, dan kaldu bubuk secukupnya'
      ],
      steps: [
        'Bersihkan ikan patin, potong menjadi 4-5 bagian, lumuri dengan air jeruk nipis dan garam',
        'Haluskan cabai merah, cabai rawit, bawang merah, bawang putih, kunyit, dan jahe',
        'Panaskan minyak, tumis bumbu halus hingga harum',
        'Tambahkan daun jeruk dan serai, tumis hingga matang',
        'Masukkan air, didihkan',
        'Masukkan ikan patin, masak dengan api sedang selama 10 menit',
        'Tambahkan tomat, belimbing wuluh, dan air asam jawa',
        'Bumbui dengan garam, gula, dan kaldu bubuk, koreksi rasa',
        'Masak hingga ikan matang dan bumbu meresap (sekitar 5 menit)',
        'Sajikan hangat dengan nasi putih'
      ],
    ),
    Recipe(
      id: '10',
      fishType: 'Ikan Patin',
      name: 'Gulai Ikan Patin',
      image: 'assets/images/resep/patin/resep2.jpeg',
      cookingTime: '45 menit',
      difficulty: 'Sedang',
      servings: 4,
      ingredients: [
        '1 ekor ikan patin (600-800 gram)',
        '400 ml santan kental',
        '2 lembar daun salam',
        '3 lembar daun jeruk',
        '2 batang serai, memarkan',
        '2 cm lengkuas, memarkan',
        '1 sdm air asam jawa',
        'Garam dan gula secukupnya',
        'Bumbu halus:',
        '8 siung bawang merah',
        '5 siung bawang putih',
        '5 buah cabai merah',
        '3 cm kunyit',
        '2 cm jahe',
        '3 butir kemiri',
        '1 sdt ketumbar'
      ],
      steps: [
        'Bersihkan ikan patin, potong menjadi beberapa bagian',
        'Haluskan semua bumbu halus',
        'Tumis bumbu halus dengan daun salam, daun jeruk, serai, dan lengkuas hingga harum',
        'Masukkan santan, aduk rata',
        'Tambahkan air asam jawa, garam, dan gula',
        'Masukkan ikan patin, masak dengan api kecil hingga matang',
        'Aduk sesekali agar santan tidak pecah',
        'Koreksi rasa, angkat dan sajikan hangat'
      ],
    ),

    // Resep Ikan Mujair
    Recipe(
      id: '11',
      fishType: 'Ikan Mujair',
      name: 'Mujair Goreng Bumbu Rempah',
      image: 'assets/images/resep/mujair/resep1.jpeg',
      cookingTime: '50 menit',
      difficulty: 'Sedang',
      servings: 2,
      ingredients: [
        '2 ekor ikan mujair',
        '1 sdm cuka/air asam',
        '5 siung bawang putih',
        '3 buah bawang merah',
        '2 sdt lengkuas cincang',
        '3 sdt ketumbar sangrai',
        '1 sdt garam',
        '2 sdt gula',
        'Minyak untuk menggoreng'
      ],
      steps: [
        'Bersihkan ikan mujair, belah punggungnya tanpa terputus',
        'Rendam ikan dengan cuka/air asam selama 30 menit, cuci dan tiriskan',
        'Haluskan bawang putih, bawang merah, lengkuas, ketumbar, garam, dan gula',
        'Aduk dan remas-remas ikan dengan bumbu halus',
        'Letakkan di nampan, jemur sampai setengah kering',
        'Goreng ikan mujair berbumbu sampai matang dan garing',
        'Sajikan hangat dengan nasi dan sambal'
      ],
    ),

    Recipe(
      id: '12',
      fishType: 'Ikan Mujair',
      name: 'Mujair Bumbu Kuning',
      image: 'assets/images/resep/mujair/resep2.jpeg',
      cookingTime: '35 menit',
      difficulty: 'Sedang',
      servings: 4,
      ingredients: [
        '1 kg ikan mujair yang sudah digoreng',
        'Air secukupnya',
        '6 siung bawang merah',
        '4 siung bawang putih',
        '2 cm kunyit',
        '1 cm jahe',
        '3 biji kemiri',
        '2 lembar daun salam',
        '1 batang serai, memarkan',
        'Cabai rawit sesuai selera',
        'Garam secukupnya',
        'Gula putih secukupnya',
        'Penyedap rasa (opsional)',
        'Minyak untuk menumis'
      ],
      steps: [
        'Goreng ikan mujair terlebih dahulu hingga matang',
        'Haluskan bawang merah, bawang putih, kunyit, jahe, dan kemiri',
        'Tumis bumbu halus hingga wangi',
        'Masukkan daun salam, serai, dan cabai rawit',
        'Tambahkan air putih secukupnya',
        'Bumbui dengan garam, gula, dan penyedap rasa, koreksi rasa',
        'Masukkan ikan yang sudah digoreng',
        'Diamkan sampai air meresap dan bumbu meresap',
        'Angkat dan sajikan ikan mujair bumbu kuning'
      ],
    ),

    Recipe(
      id: '13',
      fishType: 'Ikan Mujair',
      name: 'Pepes Ikan Mujair',
      image: 'assets/images/resep/mujair/resep3.jpg',
      cookingTime: '2 jam',
      difficulty: 'Sulit',
      servings: 2,
      ingredients: [
        '1 ekor ikan mujair besar',
        '1 batang daun bawang, iris',
        '2 genggam daun kemangi',
        '10 cabai rawit utuh',
        '1 batang serai, geprek',
        '1 lembar daun salam',
        '1 buah jeruk nipis',
        '10 cabai merah',
        '5 siung bawang merah',
        '3 siung bawang putih',
        '2 cm jahe',
        '3 cm lengkuas',
        '2 cm kunyit',
        '2 butir kemiri',
        '1 sdm garam',
        '1 sdt gula',
        'Daun pisang untuk membungkus'
      ],
      steps: [
        'Lumuri ikan dengan garam dan jeruk nipis, sisihkan 15 menit lalu cuci bersih',
        'Haluskan cabai merah, bawang merah, bawang putih, jahe, lengkuas, kunyit, kemiri, garam, dan gula',
        'Tumis bumbu halus sampai harum',
        'Balur bumbu ke ikan sampai ke bagian dalam, diamkan minimal 1 jam',
        'Siapkan daun pisang, beri kemangi, daun bawang, rawit, serai, dan daun salam',
        'Taruh ikan beserta semua bumbunya di atas daun pisang',
        'Tambahkan sisa kemangi, rawit, dan daun bawang',
        'Bungkus ikan dengan rapat',
        'Kukus ikan selama 5-8 jam untuk mendapatkan duri lunak',
        'Panggang ikan di atas teflon sampai harum dan daun kecoklatan',
        'Sajikan panas dengan nasi hangat'
      ],
    ),
  ];

  // Method untuk mendapatkan resep berdasarkan jenis ikan
  static List<Recipe> getRecipesByFishType(String fishType) {
    return allRecipes.where((recipe) => recipe.fishType == fishType).toList();
  }

  // Method untuk mendapatkan resep berdasarkan ID
  static Recipe? getRecipeById(String id) {
    try {
      return allRecipes.firstWhere((recipe) => recipe.id == id);
    } catch (e) {
      return null;
    }
  }

  // Method untuk mendapatkan semua jenis ikan yang tersedia
  static List<String> getAvailableFishTypes() {
    return allRecipes.map((recipe) => recipe.fishType).toSet().toList();
  }
}
