import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/dimensions.dart';
import '../../../core/constants/typography.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/search_field.dart';
import '../../../shared/widgets/custom_footer.dart';
import '../widgets/collection_card.dart';
import '../models/collection_model.dart';
import 'collection_detail_page.dart';

class CollectionPage extends StatefulWidget {
  const CollectionPage({super.key});

  @override
  State<CollectionPage> createState() => _CollectionPageState();
}

class _CollectionPageState extends State<CollectionPage> {
  final List<CollectionItem> _collections = CollectionItem.sampleData;
  List<CollectionItem> _filteredCollections = [];
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'Semua';

  final List<String> _categories = [
    'Semua',
    'Ikan Air Tawar',
    'Ikan Hias',
    'Ikan Konsumsi',
    'Ikan Predator',
    'Ikan Langka'
  ];

  @override
  void initState() {
    super.initState();
    _filteredCollections = _collections;
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    _filterCollections(query, _selectedCategory);
  }

  void _filterCollections(String query, String category) {
    setState(() {
      _filteredCollections = _collections.where((collection) {
        final matchesSearch = query.isEmpty ||
            collection.title.toLowerCase().contains(query) ||
            collection.description.toLowerCase().contains(query) ||
            collection.scientificName.toLowerCase().contains(query) ||
            collection.categories
                .any((cat) => cat.toLowerCase().contains(query));

        final matchesCategory = category == 'Semua' ||
            collection.categories.any((cat) => cat == category);

        return matchesSearch && matchesCategory;
      }).toList();
    });
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
    });
    _filterCollections(_searchController.text.toLowerCase(), category);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Koleksi Ikan',
        showBackButton: true,
        onBackPressed: () {
          Navigator.of(context).pop();
        },
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppDimensions.marginStandard),
            child: SearchField(
              controller: _searchController,
              hintText: 'Cari jenis ikan...',
              onChanged: (value) => _onSearchChanged(),
            ),
          ),

          // Category Filter - TAMBAHAN BARU
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.marginStandard),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = _selectedCategory == category;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(
                      category,
                      style: AppTypography.caption.copyWith(
                        color:
                            isSelected ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                    selected: isSelected,
                    backgroundColor: AppColors.background,
                    selectedColor: AppColors.primary,
                    checkmarkColor: Colors.white,
                    onSelected: (selected) => _onCategorySelected(category),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color:
                            isSelected ? AppColors.primary : AppColors.border,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 8),

          // Info jumlah koleksi
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.marginStandard),
            child: Row(
              children: [
                Text(
                  '${_filteredCollections.length} jenis ikan ditemukan',
                  style: AppTypography.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          Expanded(
            child: _filteredCollections.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.set_meal,
                          size: 64,
                          color: AppColors.textSecondary,
                        ),
                        SizedBox(height: AppDimensions.paddingDefault),
                        Text(
                          'Tidak ada ikan yang ditemukan',
                          style: AppTypography.body,
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Coba kata kunci atau kategori lain',
                          style: AppTypography.caption,
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.marginStandard),
                    itemCount: _filteredCollections.length,
                    itemBuilder: (context, index) {
                      final collection = _filteredCollections[index];
                      return CollectionCard(
                        collection: collection,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CollectionDetailPage(
                                collectionId: collection.id,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: const CustomFooter(currentPage: '/collection'),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
