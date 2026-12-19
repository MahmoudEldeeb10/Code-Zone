import '../../l10n/app_localizations.dart';
import '../network/app_exception.dart';

/// Usage inside a widget:
///   Text(error.localized(context.l10n))
extension AppExceptionMessage on AppException {
  String localized(AppLocalizations l10n) {
    switch (type) {
      case ExceptionType.noInternet:
        return l10n.errorNoInternet;
      case ExceptionType.timeout:
        return l10n.errorTimeout;
      case ExceptionType.unauthorized:
        return l10n.errorUnauthorized;
      case ExceptionType.server:
        return l10n.errorServer;
      case ExceptionType.emailInUse:
        return l10n.errorEmailInUse;
      case ExceptionType.tooManyRequests:
        return l10n.errorTooManyRequests;
      case ExceptionType.unknown:
        return l10n.errorUnknown;
    }
  }
}