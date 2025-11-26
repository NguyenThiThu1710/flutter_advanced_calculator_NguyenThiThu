import 'package:flutter/material.dart';
import '../models/calculator_settings.dart';
import '../services/storage_service.dart';

class ThemeProvider extends ChangeNotifier {
  final StorageService storageService;
  CalculatorSettings _settings = const CalculatorSettings();

  ThemeProvider(this.storageService);

  CalculatorSettings get settings => _settings;

  ThemeOption get themeOption => _settings.themeOption;
  AngleMode get angleMode => _settings.angleMode;
  int get decimalPrecision => _settings.decimalPrecision;
  bool get hapticFeedback => _settings.hapticFeedback;
  bool get soundEffects => _settings.soundEffects;
  int get historySize => _settings.historySize;

  ThemeMode get themeMode {
    switch (_settings.themeOption) {
      case ThemeOption.light:
        return ThemeMode.light;
      case ThemeOption.dark:
        return ThemeMode.dark;
      case ThemeOption.system:
      default:
        return ThemeMode.system;
    }
  }

  ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: Color(0xFF1E1E1E),
        onPrimary: Colors.white,
        secondary: Color(0xFF424242),
        onSecondary: Colors.white,
        error: Color(0xFFFF6B6B), // accent light
        onError: Colors.white,
        background: Color(0xFFF5F5F5),
        onBackground: Color(0xFF1E1E1E),
        surface: Colors.white,
        onSurface: Color(0xFF1E1E1E),
      ),
    );
  }

  ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFF121212),
        onPrimary: Colors.white,
        secondary: Color(0xFF2C2C2C),
        onSecondary: Colors.white,
        error: Color(0xFF4ECDC4), // accent dark
        onError: Colors.black,
        background: Color(0xFF121212),
        onBackground: Colors.white,
        surface: Color(0xFF1E1E1E),
        onSurface: Colors.white,
      ),
    );
  }

  Future<void> load() async {
    _settings = await storageService.loadSettings();
    notifyListeners();
  }

  void updateSettings(CalculatorSettings newSettings) {
    _settings = newSettings;
    storageService.saveSettings(_settings);
    notifyListeners();
  }
}
