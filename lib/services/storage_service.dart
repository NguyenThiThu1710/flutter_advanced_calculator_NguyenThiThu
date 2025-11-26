import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/calculation_history.dart';
import '../models/calculator_settings.dart';

class StorageService {
  static const _keyHistory = 'calc_history';
  static const _keySettings = 'calc_settings';
  static const _keyMode = 'calc_mode';
  static const _keyMemory = 'calc_memory';

  Future<SharedPreferences> get _prefs async =>
      await SharedPreferences.getInstance();

  // History
  Future<void> saveHistory(List<CalculationItem> items) async {
    final prefs = await _prefs;
    final list = items.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(_keyHistory, list);
  }

  Future<List<CalculationItem>> loadHistory() async {
    final prefs = await _prefs;
    final list = prefs.getStringList(_keyHistory) ?? [];
    return list
        .map((e) => CalculationItem.fromJson(jsonDecode(e)))
        .toList();
  }

  // Settings
  Future<void> saveSettings(CalculatorSettings settings) async {
    final prefs = await _prefs;
    await prefs.setString(_keySettings, jsonEncode(settings.toJson()));
  }

  Future<CalculatorSettings> loadSettings() async {
    final prefs = await _prefs;
    final jsonStr = prefs.getString(_keySettings);
    if (jsonStr == null) return const CalculatorSettings();
    return CalculatorSettings.fromJson(jsonDecode(jsonStr));
  }

  // Mode
  Future<void> saveMode(String mode) async {
    final prefs = await _prefs;
    await prefs.setString(_keyMode, mode);
  }

  Future<String?> loadMode() async {
    final prefs = await _prefs;
    return prefs.getString(_keyMode);
  }

  // Memory
  Future<void> saveMemory(double value) async {
    final prefs = await _prefs;
    await prefs.setDouble(_keyMemory, value);
  }

  Future<double?> loadMemory() async {
    final prefs = await _prefs;
    return prefs.getDouble(_keyMemory);
  }
}
