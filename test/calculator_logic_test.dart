import 'package:flutter_test/flutter_test.dart';
import 'package:advanced_calculator/utils/calculator_logic.dart';
import 'package:advanced_calculator/models/calculator_settings.dart';

void main() {
  final settings = CalculatorSettings(
    decimalPrecision: 5,
    angleMode: AngleMode.deg,
    themeOption: ThemeOption.system,
    hapticFeedback: false,
    soundEffects: false,
    historySize: 50,
  );

  final logic = CalculatorLogic(settings);

  test('Simple addition', () {
    expect(logic.calculate("2+3"), 5);
  });

  test('Parentheses', () {
    expect(logic.calculate("(2+3)*4"), 20);
  });

  test('Trigonometry sin(90°)', () {
    expect(logic.calculate("sin(90)"), closeTo(1.0, 0.0001));
  });

  test('Logarithm log₂(8)', () {
    expect(logic.calculate("log2(8)"), 3);
  });

  test('Factorial 5!', () {
    expect(logic.calculate("5!"), 120);
  });
}
