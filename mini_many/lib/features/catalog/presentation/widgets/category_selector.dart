import 'package:flutter/material.dart';
import 'package:mini_many/core/theme/app_spacing.dart';
import 'package:mini_many/generated/l10n.dart';

import '../../domain/entities/product_category.dart';

class CategorySelector extends StatelessWidget {
  const CategorySelector({
    required this.categories,
    required this.selectedCategoryId,
    required this.onSelected,
    super.key,
  });

  final List<ProductCategory> categories;
  final String? selectedCategoryId;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    final languageCode = Localizations.localeOf(context).languageCode;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          ChoiceChip(
            label: Text(S.of(context).allCategories),
            selected: selectedCategoryId == null,
            onSelected: (_) => onSelected(null),
          ),
          for (final category in categories) ...[
            const SizedBox(width: AppSpacing.sm),
            ChoiceChip(
              label: Text(category.name.resolve(languageCode)),
              selected: selectedCategoryId == category.id,
              onSelected: (_) => onSelected(category.id),
            ),
          ],
        ],
      ),
    );
  }
}
