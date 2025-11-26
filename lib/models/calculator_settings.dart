enum ThemeOption { light, dark, system }
enum AngleMode { deg, rad }

class CalculatorSettings {
  final ThemeOption themeOption;
  final int decimalPrecision;
  final AngleMode angleMode;
  final bool hapticFeedback;
  final bool soundEffects;
  final int historySize; // 25 / 50 / 100

  const CalculatorSettings({
    this.themeOption = ThemeOption.system,
    this.decimalPrecision = 2,
    this.angleMode = AngleMode.deg,
    this.hapticFeedback = true,
    this.soundEffects = true,
    this.historySize = 50,
  });

  CalculatorSettings copyWith({
    ThemeOption? themeOption,
    int? decimalPrecision,
    AngleMode? angleMode,
    bool? hapticFeedback,
    bool? soundEffects,
    int? historySize,
  }) {
    return CalculatorSettings(
      themeOption: themeOption ?? this.themeOption,
      decimalPrecision: decimalPrecision ?? this.decimalPrecision,
      angleMode: angleMode ?? this.angleMode,
      hapticFeedback: hapticFeedback ?? this.hapticFeedback,
      soundEffects: soundEffects ?? this.soundEffects,
      historySize: historySize ?? this.historySize,
    );
  }

  Map<String, dynamic> toJson() => {
        'themeOption': themeOption.index,
        'decimalPrecision': decimalPrecision,
        'angleMode': angleMode.index,
        'hapticFeedback': hapticFeedback,
        'soundEffects': soundEffects,
        'historySize': historySize,
      };

  factory CalculatorSettings.fromJson(Map<String, dynamic> json) {
    return CalculatorSettings(
      themeOption: ThemeOption.values[json['themeOption'] ?? 2],
      decimalPrecision: json['decimalPrecision'] ?? 2,
      angleMode: AngleMode.values[json['angleMode'] ?? 0],
      hapticFeedback: json['hapticFeedback'] ?? true,
      soundEffects: json['soundEffects'] ?? true,
      historySize: json['historySize'] ?? 50,
    );
  }
}
