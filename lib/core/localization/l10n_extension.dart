import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';

/// Use it like this: Text(context.l10n.navCourses)
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
