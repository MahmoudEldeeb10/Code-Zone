import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../data/models/course_category.dart';
import '../category_names.dart';
import '../cubit/courses_cubit.dart';

/// Horizontal row of category buttons. The selected one is filled green.
class CategoryFilterBar extends StatelessWidget {
  const CategoryFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    // Rebuild only when the selected category changes.
    final String selected = context.select(
      (CoursesCubit cubit) => cubit.state.categoryKey,
    );

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: CourseCategory.filters.length,
        separatorBuilder: (context, index) {
          return const SizedBox(width: AppSpacing.sm);
        },
        itemBuilder: (context, index) {
          final String key = CourseCategory.filters[index];
          return _CategoryChip(
            label: l10n.categoryName(key),
            isSelected: key == selected,
            onTap: () => context.read<CoursesCubit>().selectCategory(key),
          );
        },
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    // Material animates its color change smoothly.
    return Material(
      color: isSelected ? colors.primary : colors.primaryContainer,
      shape: const StadiumBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          child: Center(
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: (context.text.labelMedium ?? const TextStyle()).copyWith(
                fontWeight: FontWeight.w700,
                color: isSelected ? colors.onPrimary : colors.primary,
              ),
              child: Text(label),
            ),
          ),
        ),
      ),
    );
  }
}
