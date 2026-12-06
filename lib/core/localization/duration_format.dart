import '../../l10n/app_localizations.dart';

/// Usage: Text(context.l10n.durationText(80))  ->  "ساعة و20 دقيقة"
extension DurationText on AppLocalizations {
  String durationText(int totalMinutes) {
    final int hours = totalMinutes ~/ 60;
    final int minutes = totalMinutes % 60;

    if (hours == 0) return durationMinutes(minutes);
    if (minutes == 0) return durationHours(hours);

    return durationHoursAndMinutes(
      durationHours(hours),
      durationMinutes(minutes),
    );
  }
}
