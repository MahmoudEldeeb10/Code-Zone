import '../../../l10n/app_localizations.dart';
import '../data/models/course_category.dart';

/// Usage: Text(context.l10n.categoryName(CourseCategory.bac2))
extension CategoryName on AppLocalizations {
  String categoryName(String key) {
    switch (key) {
      case CourseCategory.all:
        return categoryAll;
      case CourseCategory.bac2:
        return categoryBac2;
      case CourseCategory.bac1:
        return categoryBac1;
      case CourseCategory.prep3:
        return categoryPrep3;
      case CourseCategory.prep2:
        return categoryPrep2;
      case CourseCategory.prep1:
        return categoryPrep1;
      default:
        return key; // Unknown category: show the key instead of crashing.
    }
  }
}
