import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/dimensions.dart';
import '../../../core/constants/typography.dart';
import '../models/collection_model.dart';

class CollectionCard extends StatelessWidget {
  final CollectionItem collection;
  final VoidCallback onTap;

  const CollectionCard({
    super.key,
    required this.collection,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: AppDimensions.marginStandard),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white,
                AppColors.waterLight.withOpacity(0.3),
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingDefault),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image container
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: _getCategoryColor(collection.categories.first),
                    borderRadius:
                        BorderRadius.circular(AppDimensions.borderRadius),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: _buildImage(),
                ),
                const SizedBox(width: AppDimensions.paddingDefault),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        collection.title,
                        style: AppTypography.h3.copyWith(
                          color: AppColors.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        collection.scientificName,
                        style: AppTypography.caption.copyWith(
                          color: AppColors.textSecondary,
                          fontStyle: FontStyle.italic,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        collection.description,
                        style: AppTypography.bodySmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          // Kategori
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  _getCategoryColor(collection.categories.first)
                                      .withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: _getCategoryColor(
                                        collection.categories.first)
                                    .withOpacity(0.5),
                              ),
                            ),
                            child: Text(
                              collection.categories.first,
                              style: AppTypography.caption.copyWith(
                                color: _getCategoryColor(
                                    collection.categories.first),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          // Ukuran
                          if (collection.size.isNotEmpty)
                            Row(
                              children: [
                                Icon(
                                  Icons.straighten,
                                  size: 14,
                                  color: AppColors.textSecondary,
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  collection.size,
                                  style: AppTypography.caption,
                                ),
                              ],
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppDimensions.paddingSmall),
                Icon(
                  Icons.chevron_right,
                  color: AppColors.textSecondary,
                  size: AppDimensions.iconSizeMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (collection.images.isEmpty) {
      return _buildPlaceholderIcon();
    }

    final imagePath = collection.images.first;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
      child: Image.asset(
        imagePath,
        fit: BoxFit.cover,
        width: 80,
        height: 80,
        errorBuilder: (context, error, stackTrace) {
          return _buildPlaceholderIcon();
        },
      ),
    );
  }

  Widget _buildPlaceholderIcon() {
    return Container(
      decoration: BoxDecoration(
        color: _getCategoryColor(collection.categories.first).withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
      ),
      child: Icon(
        _getCategoryIcon(collection.categories.first),
        color: _getCategoryColor(collection.categories.first),
        size: 30,
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Ikan Air Tawar':
        return AppColors.primary;
      case 'Ikan Hias':
        return Colors.purple;
      case 'Ikan Konsumsi':
        return Colors.orange;
      case 'Ikan Predator':
        return Colors.red;
      case 'Ikan Langka':
        return Colors.amber;
      default:
        return AppColors.secondary;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Ikan Air Tawar':
        return Icons.water_drop;
      case 'Ikan Hias':
        return Icons.color_lens;
      case 'Ikan Konsumsi':
        return Icons.restaurant;
      case 'Ikan Predator':
        return Icons.pets;
      case 'Ikan Langka':
        return Icons.visibility_off;
      default:
        return Icons.set_meal;
    }
  }
}
