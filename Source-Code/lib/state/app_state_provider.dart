import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/services/local_storage_service.dart';

/// Manages app-wide settings: onboarding status, guest mode, theme mode,
/// and reading size.
class AppStateProvider extends ChangeNotifier {
  AppStateProvider(this._storage) {
    _onboardingComplete = _storage.getBool(AppConstants.keyOnboardingComplete);
    _isGuest = _storage.getBool(AppConstants.keyGuestMode);
    _themeMode = _readThemeMode(_storage.getString(AppConstants.keyThemeMode));
    _largeText = _storage.getBool(AppConstants.keyLargeText);
  }

  final LocalStorageService _storage;

  late bool _onboardingComplete;
  late bool _isGuest;
  late ThemeMode _themeMode;
  late bool _largeText;

  bool get onboardingComplete => _onboardingComplete;
  bool get isGuest => _isGuest;
  ThemeMode get themeMode => _themeMode;
  bool get largeText => _largeText;

  Future<void> completeOnboarding({bool asGuest = false}) async {
    _onboardingComplete = true;
    _isGuest = asGuest;
    await _storage.setBool(AppConstants.keyOnboardingComplete, true);
    await _storage.setBool(AppConstants.keyGuestMode, asGuest);
    notifyListeners();
  }

  Future<void> enterAsGuest() => completeOnboarding(asGuest: true);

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
