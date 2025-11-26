import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';
import '../providers/history_provider.dart';
import '../models/calculator_mode.dart';
import 'calculator_button.dart';

class ButtonGrid extends StatelessWidget {
  const ButtonGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final calcRead = context.read<CalculatorProvider>();
    final history = context.read<HistoryProvider>();
    final calcWatch = context.watch<CalculatorProvider>();
    final mode = calcWatch.mode;
    final second = calcWatch.secondMode;

    List<List<String>> rows;

    if (mode == CalculatorMode.scientific) {
      if (!second) {
        rows = [
          ['2nd', 'sin', 'cos', 'tan', 'Ln', 'log'],
          ['x²', '√', 'x^y', '(', ')', '÷'],
          ['MC', '7', '8', '9', 'C', '×'],
          ['MR', '4', '5', '6', 'CE', '-'],
          ['M+', '1', '2', '3', '%', '+'],
          ['M-', '±', '0', '.', 'Π', '='],
        ];
      } else {
        rows = [
          ['2nd', 'asin', 'acos', 'atan', 'Ln', 'log₂'],
          ['x³', '∛', 'x^y', '(', ')', '÷'],
          ['MC', '7', '8', '9', 'C', '×'],
          ['MR', '4', '5', '6', 'CE', '-'],
          ['M+', '1', '2', '3', '%', '+'],
          ['M-', '±', '0', '.', 'Π', '='],
        ];
      }
    } else if (mode == CalculatorMode.programmer) {
      rows = [
        ['BIN', 'OCT', 'DEC', 'HEX'],
        ['AND', 'OR', 'XOR', 'NOT'],
        ['<<', '>>', '', 'C'],
        ['A', 'B', 'C', 'D'],
        ['E', 'F', '0', '1'],
        ['2', '3', '4', '5'],
        ['6', '7', '8', '9'],
        ['=', '', '', ''],
      ];
    } else {
      rows = [
        ['C', 'CE', '%', '÷'],
        ['7', '8', '9', '×'],
        ['4', '5', '6', '-'],
        ['1', '2', '3', '+'],
        ['±', '0', '.', '='],
      ];
    }

    Widget buildButton(String label) {
      if (label.isEmpty) {
        return const Expanded(child: SizedBox.shrink());
      }

      final isAccent = label == '=';
      final isSecondary = [
        'C',
        'CE',
        '%',
        '÷',
        '×',
        '-',
        '+',
        '±',
        'MC',
        'MR',
        'M+',
        'M-',
        '2nd',
        'Ln',
        'log',
        'log₂',
        'x²',
        'x³',
        '√',
        '∛',
        'x^y',
        '(',
        ')',
        'Π',
        'BIN',
        'OCT',
        'DEC',
        'HEX',
        'AND',
        'OR',
        'XOR',
        'NOT',
        '<<',
        '>>',
        'A',
        'B',
        'C',
        'D',
        'E',
        'F',
        'asin',
        'acos',
        'atan',
        'n!',
      ].contains(label);

      VoidCallback onTap = () {
        switch (label) {
          case 'C':
            calcRead.clearAll();
            break;
          case 'CE':
            calcRead.deleteLast();
            break;
          case '=':
            if (mode == CalculatorMode.programmer) {
              calcRead.calculateProgrammer();
            } else {
              calcRead.calculate();
            }
            break;
          case 'MC':
            calcRead.memoryClear();
            break;
          case 'MR':
            calcRead.memoryRecall();
            break;
          case 'M+':
            calcRead.memoryAdd();
            break;
          case 'M-':
            calcRead.memorySubtract();
            break;
          case 'sin':
            calcRead.input('sin(');
            break;
          case 'cos':
            calcRead.input('cos(');
            break;
          case 'tan':
            calcRead.input('tan(');
            break;
          case 'asin':
            calcRead.input('asin(');
            break;
          case 'acos':
            calcRead.input('acos(');
            break;
          case 'atan':
            calcRead.input('atan(');
            break;
          case 'Ln':
            calcRead.input('ln(');
            break;
          case 'log':
            calcRead.input('log(');
            break;
          case 'log₂':
            calcRead.input('log2(');
            break;
          case 'x²':
            calcRead.input('^2');
            break;
          case 'x³':
            calcRead.input('^3');
            break;
          case '√':
            calcRead.input('sqrt(');
            break;
          case '∛':
            calcRead.input('cbrt(');
            break;
          case 'x^y':
            calcRead.input('^');
            break;
          case '(':
          case ')':
            calcRead.input(label);
            break;
          case 'Π':
            calcRead.input('π');
            break;
          case 'n!':
            calcRead.input('!');
            break;
          case '2nd':
            calcRead.toggleSecondMode();
            break;
          case 'BIN':
          case 'OCT':
          case 'DEC':
          case 'HEX':
            calcRead.changeProgrammerBase(label);
            break;
          case 'AND':
          case 'OR':
          case 'XOR':
            calcRead.input(label);
            break;
          case 'NOT':
            calcRead.input('NOT');
            break;
          case '<<':
          case '>>':
            calcRead.input(label);
            break;
          default:
            calcRead.input(label);
        }
      };

      VoidCallback? onLongPress;
      if (label == 'C') {
        onLongPress = () {
          history.clear();
        };
      }

      return CalculatorButton(
        label: label,
        onTap: onTap,
        onLongPress: onLongPress,
        isAccent: isAccent,
        isSecondary: isSecondary,
      );
    }

    return Column(
      children: rows
          .map(
            (row) => Expanded(
              child: Row(
                children: row.map(buildButton).toList(),
              ),
            ),
          )
          .toList(),
    );
  }
}
