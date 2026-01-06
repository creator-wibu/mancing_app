import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/dimensions.dart';
import '../../../core/constants/typography.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_footer.dart';
import '../models/recipe_model.dart'; // Hanya import model

class RecipesPage extends StatelessWidget {
  final String fishName;
  final String fishId;

  const RecipesPage({
    super.key,
    required this.fishName,
    required this.fishId,
  });

  @override
  Widget build(BuildContext context) {
    // Langsung ambil data dari model
    final List<Recipe> recipes = Recipe.getRecipesByFishType(fishName);

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Resep $fishName',
        showBackButton: true,
      ),
      body: recipes.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(AppDimensions.marginStandard),
              itemCount: recipes.length,
              itemBuilder: (context, index) {
                return _buildRecipeCard(recipes[index], context);
              },
            ),
      bottomNavigationBar: const CustomFooter(currentPage: '/collection'),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.restaurant_menu,
            size: 64,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: AppDimensions.paddingLarge),
          Text(
            'Belum ada resep untuk $fishName',
            style: AppTypography.h3,
          ),
          const SizedBox(height: AppDimensions.paddingDefault),
          Text(
            'Resep akan segera ditambahkan',
            style: AppTypography.body.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecipeCard(Recipe recipe, BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppDimensions.marginStandard),
      elevation: 2,
      child: InkWell(
        onTap: () {
          _showRecipeDetail(context, recipe);
        },
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar makanan
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(AppDimensions.borderRadius),
                  color: AppColors.primary.withOpacity(0.1),
                ),
                child: ClipRRect(
                  borderRadius:
                      BorderRadius.circular(AppDimensions.borderRadius),
                  child: Image.asset(
                    recipe.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppColors.primary.withOpacity(0.1),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.restaurant_menu,
                                  size: 40, color: AppColors.primary),
                              const SizedBox(height: 8),
                              Text(
                                recipe.name,
                                style: AppTypography.body
                                    .copyWith(color: AppColors.primary),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Nama resep
              Text(
                recipe.name,
                style: AppTypography.h3,
              ),

              const SizedBox(height: 8),

              // Info resep
              Row(
                children: [
                  _buildRecipeInfo(Icons.access_time, recipe.cookingTime),
                  const SizedBox(width: 16),
                  _buildRecipeInfo(
                      Icons.restaurant, '${recipe.servings} porsi'),
                  const SizedBox(width: 16),
                  _buildRecipeInfo(Icons.flag, recipe.difficulty),
                ],
              ),

              const SizedBox(height: 12),

              // Tombol detail
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () {
                    _showRecipeDetail(context, recipe);
                  },
                  icon: Icon(Icons.menu_book, color: AppColors.primary),
                  label: Text(
                    'Lihat Resep Lengkap',
                    style:
                        AppTypography.body.copyWith(color: AppColors.primary),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecipeInfo(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        Text(
          text,
          style: AppTypography.caption.copyWith(color: AppColors.textSecondary),
        ),
      ],
    );
  }

  void _showRecipeDetail(BuildContext context, Recipe recipe) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.9,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(AppDimensions.borderRadiusLarge),
              topRight: Radius.circular(AppDimensions.borderRadiusLarge),
            ),
          ),
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppDimensions.borderRadiusLarge),
                    topRight: Radius.circular(AppDimensions.borderRadiusLarge),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.restaurant_menu, color: Colors.white),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        recipe.name,
                        style: AppTypography.h2.copyWith(color: Colors.white),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Gambar
                      Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(AppDimensions.borderRadius),
                          color: AppColors.primary.withOpacity(0.1),
                        ),
                        child: ClipRRect(
                          borderRadius:
                              BorderRadius.circular(AppDimensions.borderRadius),
                          child: Image.asset(
                            recipe.image,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: AppColors.primary.withOpacity(0.1),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.restaurant_menu,
                                          size: 40, color: AppColors.primary),
                                      const SizedBox(height: 8),
                                      Text(
                                        recipe.name,
                                        style: AppTypography.body
                                            .copyWith(color: AppColors.primary),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Info resep
                      _buildDetailInfo(recipe),

                      const SizedBox(height: 20),

                      // Bahan-bahan
                      Text(
                        'Bahan-bahan:',
                        style: AppTypography.h3,
                      ),
                      const SizedBox(height: 12),
                      ...recipe.ingredients
                          .map<Widget>(
                            (ingredient) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(Icons.circle,
                                      size: 8, color: AppColors.primary),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      ingredient,
                                      style: AppTypography.body,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),

                      const SizedBox(height: 20),

                      // Cara membuat
                      Text(
                        'Cara Membuat:',
                        style: AppTypography.h3,
                      ),
                      const SizedBox(height: 12),
                      ...recipe.steps
                          .asMap()
                          .entries
                          .map<Widget>(
                            (entry) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      color: AppColors.primary,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: Text(
                                        '${entry.key + 1}',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      entry.value,
                                      style: AppTypography.body,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailInfo(Recipe recipe) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildDetailItem(Icons.access_time, 'Waktu', recipe.cookingTime),
          _buildDetailItem(Icons.people, 'Porsi', '${recipe.servings}'),
          _buildDetailItem(Icons.flag, 'Kesulitan', recipe.difficulty),
        ],
      ),
    );
  }

  Widget _buildDetailItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary, size: 24),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTypography.caption.copyWith(color: AppColors.textSecondary),
        ),
        Text(
          value,
          style: AppTypography.body.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}
