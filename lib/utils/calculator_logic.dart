import '../models/calculator_settings.dart';
import 'expression_parser.dart';

class CalculatorLogic {
  final CalculatorSettings settings;
  late final ExpressionParser _parser;

  CalculatorLogic(this.settings) {
    _parser = ExpressionParser(settings);
  }

  String appendInput(String currentExpression, String input) {
    if (currentExpression.isEmpty) {
      return input;
    }

    final isDigit = RegExp(r'^\d$').hasMatch(input);
    final isDot = input == '.';
    final isOperator = RegExp(r'^[+\-×÷%]$').hasMatch(input);

    if (currentExpression == '0' && isDigit) {
      return input;
    }

    if (isOperator) {
      if (currentExpression.isEmpty) return currentExpression;
      final last = currentExpression[currentExpression.length - 1];
      if (RegExp(r'[+\-×÷%]').hasMatch(last)) {
        return currentExpression.substring(0, currentExpression.length - 1) +
            input;
      }
    }

    if (isDot) {
      final parts = _splitByOperator(currentExpression);
      final lastPart = parts.isNotEmpty ? parts.last : '';
      if (lastPart.contains('.')) {
        return currentExpression;
      }
    }

    return currentExpression + input;
  }

  String deleteLast(String currentExpression) {
    if (currentExpression.isEmpty) return currentExpression;
    if (currentExpression.length == 1) return '';
    return currentExpression.substring(0, currentExpression.length - 1);
  }

  double? calculate(String expression) {
    final trimmed = expression.trim();
    if (trimmed.isEmpty) return null;
    return _parser.evaluate(trimmed);
  }

  List<String> _splitByOperator(String expression) {
    final result = <String>[];
    var buffer = StringBuffer();

    for (var i = 0; i < expression.length; i++) {
      final ch = expression[i];
      if (RegExp(r'[+\-×÷%]').hasMatch(ch)) {
        if (buffer.isNotEmpty) {
          result.add(buffer.toString());
          buffer = StringBuffer();
        }
      } else {
        buffer.write(ch);
      }
    }

    if (buffer.isNotEmpty) {
      result.add(buffer.toString());
    }

    return result;
  }
}
