import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/services/local_storage_service.dart';

/// Manages app-wide settings: onboarding status, theme mode, and reading size.
class AppStateProvider extends ChangeNotifier {
  AppStateProvider(this._storage) {
    _onboardingComplete = _storage.getBool(AppConstants.keyOnboardingComplete);
    _themeMode = _readThemeMode(_storage.getString(AppConstants.keyThemeMode));
    _largeText = _storage.getBool(AppConstants.keyLargeText);
  }

  final LocalStorageService _storage;

  late bool _onboardingComplete;
  late ThemeMode _themeMode;
  late bool _largeText;

  bool get onboardingComplete => _onboardingComplete;
  ThemeMode get themeMode => _themeMode;
  bool get largeText => _largeText;

  Future<void> completeOnboarding() async {
    _onboardingComplete = true;
    await _storage.setBool(AppConstants.keyOnboardingComplete, true);
    notifyListeners();
  }

  Future<void> resetOnboarding() async {
    _onboardingComplete = false;
    await _storage.setBool(AppConstants.keyOnboardingComplete, false);
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await _storage.setString(AppConstants.keyThemeMode, mode.name);
    notifyListeners();
  }

  Future<void> setLargeText(bool enabled) async {
    _largeText = enabled;
    await _storage.setBool(AppConstants.keyLargeText, enabled);
    notifyListeners();
  }

  ThemeMode _readThemeMode(String? stored) {
    return ThemeMode.values.firstWhere(
      (mode) => mode.name == stored,
      orElse: () => ThemeMode.light,
    );
  }
}
