import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../cubit/courses_cubit.dart';

/// Search box. Every letter filters the list immediately.
class CoursesSearchField extends StatelessWidget {
  const CoursesSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      textInputAction: TextInputAction.search,
      onChanged: (value) => context.read<CoursesCubit>().search(value),
      decoration: InputDecoration(
        hintText: context.l10n.searchHint,
        suffixIcon: Icon(
          Icons.search_rounded,
          color: context.colors.onSurfaceVariant,
        ),
      ),
    );
  }
}
