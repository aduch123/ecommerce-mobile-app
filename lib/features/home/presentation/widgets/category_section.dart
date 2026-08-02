import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_colors.dart';
import '../../models/home_category.dart';

class CategorySection extends StatelessWidget {
  final String? selectedCategory;
  final ValueChanged<String?> onCategorySelected;

  const CategorySection({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final horizontalPadding = width < 360 ? 12.0 : 16.0;
    final spacing = width < 360 ? 5.0 : 8.0;

    final cardWidth = ((width -
                (horizontalPadding * 2) -
                (spacing * 4)) /
            5)
        .clamp(52.0, 82.0);

    final cardHeight = (width * 0.18).clamp(64.0, 82.0);

    final iconBoxSize = (width * 0.09).clamp(28.0, 40.0);

    final iconSize = (width * 0.07).clamp(20.0, 24.0);

    final textSize = (width * 0.025).clamp(9.0, 12.0);

    final categories = [
      null,
      ...homeCategories,
    ];

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: 8,
      ),
      child: Wrap(
        spacing: spacing,
        runSpacing: spacing,
        children: categories.map((category) {
          final selected = category == null
              ? selectedCategory == null
              : selectedCategory == category.apiValue;

          return GestureDetector(
            onTap: () {
              onCategorySelected(category?.apiValue);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: cardWidth,
              height: cardHeight,
              padding: const EdgeInsets.symmetric(
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: selected ? const Color.fromARGB(255, 175, 199, 192) : const Color(0xFFEAEAEA),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.035),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: iconBoxSize,
                    height: iconBoxSize,
                    decoration: BoxDecoration(
                      color: category == null
                          ? const Color(0xFFEAF3EF)
                          : Color(category.colorValue),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: category == null
                          ? Icon(
                              Icons.grid_view_rounded,
                              size: iconSize,
                              color: AppColors.primaryGreen,
                            )
                          : SvgPicture.asset(
                              category.asset,
                              width: iconSize,
                              height: iconSize,
                              fit: BoxFit.contain,
                            ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    category?.label ?? 'All',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: textSize,
                      fontWeight: FontWeight.w900,
                      color: const Color(0xFF222222),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}