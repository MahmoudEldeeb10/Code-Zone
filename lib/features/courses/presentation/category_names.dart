import '../../../l10n/app_localizations.dart';
import '../data/models/course_category.dart';

/// Usage: Text(context.l10n.categoryName(CourseCategory.math))
extension CategoryName on AppLocalizations {
  String categoryName(String key) {
    switch (key) {
      case CourseCategory.all:
        return categoryAll;
      case CourseCategory.math:
        return categoryMath;
      case CourseCategory.science:
        return categoryScience;
      case CourseCategory.languages:
        return categoryLanguages;
      default:
        return key; // Unknown category: show the key instead of crashing.
    }
  }
}
