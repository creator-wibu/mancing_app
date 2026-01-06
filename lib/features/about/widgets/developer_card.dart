import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/dimensions.dart';
import '../../../core/constants/typography.dart';

class DeveloperCard extends StatelessWidget {
  final String name;
  final String role;
  final String email;
  final String university;
  final List<String> skills;
  final String? imageUrl;

  const DeveloperCard({
    super.key,
    required this.name,
    required this.role,
    required this.email,
    required this.university,
    required this.skills,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: AppDimensions.cardElevation,
      margin: const EdgeInsets.only(bottom: AppDimensions.marginStandard),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header  avatar dan basic info
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Developer Avatar
                Container(
                  width: AppDimensions.avatarSizeLarge,
                  height: AppDimensions.avatarSizeLarge,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius:
                        BorderRadius.circular(AppDimensions.borderRadius),
                    image: imageUrl != null
                        ? DecorationImage(
                            image: AssetImage(imageUrl!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: imageUrl == null
                      ? Icon(
                          Icons.person,
                          color: AppColors.primary,
                          size: AppDimensions.iconSizeLarge,
                        )
                      : null,
                ),
                const SizedBox(width: AppDimensions.paddingDefault),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: AppTypography.h3
                            .copyWith(color: Color.fromARGB(255, 73, 133, 246)),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        role,
                        style: AppTypography.body.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // University and Email
                      Row(
                        children: [
                          Icon(
                            Icons.school,
                            size: AppDimensions.iconSizeSmall,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              university,
                              style: AppTypography.caption,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.email,
                            size: AppDimensions.iconSizeSmall,
                            color: Color.fromARGB(255, 73, 133, 246),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              email,
                              style: AppTypography.caption,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppDimensions.paddingLarge),

            // Skills Section
            Text(
              'Keahlian:',
              style: AppTypography.body.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppDimensions.paddingSmall),

            // Skills Chips
            Wrap(
              spacing: AppDimensions.paddingSmall,
              runSpacing: AppDimensions.paddingSmall,
              children: skills.map((skill) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingDefault,
                    vertical: AppDimensions.paddingSmall,
                  ),
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 73, 133, 246),
                    borderRadius:
                        BorderRadius.circular(AppDimensions.borderRadiusSmall),
                    border: Border.all(
                        color: const Color.fromARGB(255, 255, 255, 255)),
                  ),
                  child: Text(
                    skill,
                    style: AppTypography.caption.copyWith(
                      color: const Color.fromARGB(255, 255, 255, 255),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
