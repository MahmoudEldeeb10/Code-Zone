import 'package:flutter/foundation.dart';

/// Tells the screens which tab the student just opened.
/// A tab that shows changing data (like "My courses") listens to it and
/// reloads itself when it is opened.
class TabRefreshNotifier extends ChangeNotifier {
  // The order of the tabs in the bottom bar.
  static const int courses = 0;
  static const int myCourses = 1;
  static const int account = 2;

  int selectedTab = courses;

  void tabSelected(int index) {
    selectedTab = index;
    notifyListeners();
  }
}
