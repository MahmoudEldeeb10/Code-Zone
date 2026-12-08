import 'package:equatable/equatable.dart';

/// The video quality choices.
class VideoQuality {
  VideoQuality._();

  static const String auto = 'auto';
  static const String q1080 = '1080';
  static const String q720 = '720';
  static const String q480 = '480';
  static const String q360 = '360';

  /// The order of the choices in the list.
  static const List<String> all = [auto, q1080, q720, q480, q360];
}

/// The student's preferences, saved on this device.
class AppSettings extends Equatable {
  const AppSettings({
    this.notificationsEnabled = true,
    this.wifiOnlyDownloads = true,
    this.videoQuality = VideoQuality.auto,
  });

  final bool notificationsEnabled;
  final bool wifiOnlyDownloads;
  final String videoQuality;

  AppSettings copyWith({
    bool? notificationsEnabled,
    bool? wifiOnlyDownloads,
    String? videoQuality,
  }) {
    return AppSettings(
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      wifiOnlyDownloads: wifiOnlyDownloads ?? this.wifiOnlyDownloads,
      videoQuality: videoQuality ?? this.videoQuality,
    );
  }

  @override
  List<Object?> get props => [
    notificationsEnabled,
    wifiOnlyDownloads,
    videoQuality,
  ];
}
