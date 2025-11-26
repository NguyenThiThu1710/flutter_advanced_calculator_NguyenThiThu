import 'dart:math' as math;
import 'package:math_expressions/math_expressions.dart';
import '../models/calculator_settings.dart';

class ExpressionParser {
  final CalculatorSettings settings;

  ExpressionParser(this.settings);

  double evaluate(String expression) {
    var exp = expression
        .replaceAll('×', '*')
        .replaceAll('÷', '/')
        .replaceAll('π', 'pi')
        .replaceAll('Π', 'pi');

    exp = _handleFactorial(exp);
    exp = _handleLog2(exp);
    exp = _handleCbrt(exp);

    if (settings.angleMode == AngleMode.deg) {
      exp = _convertTrigToDeg(exp, 'sin');
      exp = _convertTrigToDeg(exp, 'cos');
      exp = _convertTrigToDeg(exp, 'tan');
    }

    final parser = Parser();
    final parsed = parser.parse(exp);
    final cm = ContextModel();

    cm.bindVariable(Variable('pi'), Number(math.pi));
    cm.bindVariable(Variable('e'), Number(math.e));

    final value = parsed.evaluate(EvaluationType.REAL, cm);
    return _round((value as num).toDouble(), settings.decimalPrecision);
  }

  String _convertTrigToDeg(String exp, String func) {
    final reg = RegExp('$func\\(([^()]+)\\)');
    return exp.replaceAllMapped(reg, (m) {
      final inner = m.group(1) ?? '';
      return '$func(($inner)*pi/180)';
    });
  }

  double _round(double value, int decimals) {
    final factor = math.pow(10, decimals).toDouble();
    return (value * factor).round() / factor;
  }

  String _handleLog2(String input) {
    return _replaceFuncWithExpr(
      input,
      'log2',
      (arg) => '(ln($arg)/ln(2))',
    );
  }

  String _handleCbrt(String input) {
    return _replaceFuncWithExpr(
      input,
      'cbrt',
      (arg) => '($arg)^(1/3)',
    );
  }

  String _replaceFuncWithExpr(
    String input,
    String funcName,
    String Function(String arg) builder,
  ) {
    var result = input;
    var index = 0;

    while (true) {
      final start = result.indexOf('$funcName(', index);
      if (start == -1) break;

      final openParenIndex = start + funcName.length;
      var depth = 0;
      var i = openParenIndex;

      for (; i < result.length; i++) {
        if (result[i] == '(') depth++;
        if (result[i] == ')') depth--;
        if (depth == 0) break;
      }

      if (depth != 0 || i >= result.length) {
        break;
      }

      final arg = result.substring(openParenIndex + 1, i);
      final replacement = builder(arg);

      result =
          result.substring(0, start) + replacement + result.substring(i + 1);
      index = start + replacement.length;
    }

    return result;
  }

  String _handleFactorial(String input) {
    final buffer = StringBuffer();
    var i = 0;

    while (i < input.length) {
      final ch = input[i];
      if (ch == '!') {
        var j = buffer.length - 1;
        final current = buffer.toString();
        while (j >= 0 && RegExp(r'[0-9]').hasMatch(current[j])) {
          j--;
        }
        final numberStr = current.substring(j + 1);
        if (numberStr.isEmpty) {
          buffer.write(ch);
          i++;
          continue;
        }

        final n = int.parse(numberStr);
        final fact = _factorial(n);

        final before = current.substring(0, j + 1);
        buffer
          ..clear()
          ..write(before)
          ..write(fact.toString());

        i++;
      } else {
        buffer.write(ch);
        i++;
      }
    }

    return buffer.toString();
  }

  int _factorial(int n) {
    if (n < 0) {
      throw ArgumentError('Negative factorial');
    }
    if (n == 0 || n == 1) return 1;
    var result = 1;
    for (var i = 2; i <= n; i++) {
      result *= i;
    }
    return result;
  }
}
