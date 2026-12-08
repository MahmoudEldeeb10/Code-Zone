import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/storage/local_storage.dart';
import '../../data/models/app_settings.dart';

/// Holds the app preferences and saves them on the device.
class SettingsCubit extends Cubit<AppSettings> {
  SettingsCubit(LocalStorage storage)
    : _storage = storage,
      super(
        AppSettings(
          notificationsEnabled: storage.notificationsEnabled,
          wifiOnlyDownloads: storage.wifiOnlyDownloads,
          videoQuality: _validQuality(storage.videoQuality),
        ),
      );

  final LocalStorage _storage;

  /// A saved value we do not know falls back to "auto".
  static String _validQuality(String saved) {
    return VideoQuality.all.contains(saved) ? saved : VideoQuality.auto;
  }

  Future<void> setNotifications(bool value) async {
    emit(state.copyWith(notificationsEnabled: value));
    await _storage.saveNotificationsEnabled(value);
  }

  Future<void> setWifiOnly(bool value) async {
    emit(state.copyWith(wifiOnlyDownloads: value));
    await _storage.saveWifiOnlyDownloads(value);
  }

  Future<void> setVideoQuality(String value) async {
    emit(state.copyWith(videoQuality: value));
    await _storage.saveVideoQuality(value);
  }
}
