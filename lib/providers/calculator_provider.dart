import 'package:flutter/material.dart';
import '../models/calculator_mode.dart';
import '../models/calculation_history.dart';
import '../models/calculator_settings.dart';
import '../utils/calculator_logic.dart';
import '../utils/programmer_logic.dart';
import '../services/storage_service.dart';
import 'history_provider.dart';

class CalculatorProvider extends ChangeNotifier {
  final StorageService storageService;
  final HistoryProvider historyProvider;
  CalculatorSettings settings;

  late CalculatorLogic _logic;
  final ProgrammerLogic _programmerLogic = ProgrammerLogic();

  CalculatorMode _mode = CalculatorMode.basic;
  String _expression = '';
  String _previousResult = '';
  String? _errorMessage;
  double _memory = 0.0;
  bool _hasMemory = false;
  bool _justCalculated = false;
  String _programmerBase = 'DEC';
  bool _secondMode = false;
  double _displayFontSize = 32.0;

  CalculatorProvider({
    required this.storageService,
    required this.historyProvider,
    required this.settings,
  }) {
    _logic = CalculatorLogic(settings);
    _init();
  }

  Future<void> _init() async {
    final modeStr = await storageService.loadMode();
    if (modeStr != null) {
      _mode = CalculatorMode.values.firstWhere(
        (e) => e.toString() == modeStr,
        orElse: () => CalculatorMode.basic,
      );
    }

    final mem = await storageService.loadMemory();
    if (mem != null) {
      _memory = mem;
      _hasMemory = true;
    }

    notifyListeners();
  }

  CalculatorMode get mode => _mode;
  String get expression => _expression;
  String get previousResult => _previousResult;
  String? get errorMessage => _errorMessage;
  bool get hasError => _errorMessage != null;
  bool get hasMemory => _hasMemory;
  double get memoryValue => _memory;
  String get programmerBase => _programmerBase;
  bool get secondMode => _secondMode;
  double get displayFontSize => _displayFontSize;

  void changeMode(CalculatorMode newMode) {
    _mode = newMode;
    storageService.saveMode(newMode.toString());
    _errorMessage = null;
    _justCalculated = false;
    notifyListeners();
  }

  void toggleSecondMode() {
    _secondMode = !_secondMode;
    notifyListeners();
  }

  void updateFontSize(double size) {
    _displayFontSize = size.clamp(18.0, 60.0);
    notifyListeners();
  }

  void input(String value) {
    _errorMessage = null;

    if (_mode == CalculatorMode.programmer) {
      final isHexDigit = RegExp(r'^[0-9A-F]$').hasMatch(value);

      if (isHexDigit) {
        if (_programmerBase == 'BIN' &&
            !RegExp(r'^[0-1]$').hasMatch(value)) {
          return;
        }
        if (_programmerBase == 'OCT' &&
            !RegExp(r'^[0-7]$').hasMatch(value)) {
          return;
        }
        if (_programmerBase == 'DEC' &&
            !RegExp(r'^[0-9]$').hasMatch(value)) {
          return;
        }
        _expression += value;
      } else {
        if (_expression.isNotEmpty && !_expression.endsWith(' ')) {
          _expression += ' ';
        }
        _expression += value;
        _expression += ' ';
      }

      _justCalculated = false;
      notifyListeners();
      return;
    }

    final isDigit = RegExp(r'^[0-9]$').hasMatch(value);
    final isDot = value == '.';
    final isDigitOrDot = isDigit || isDot;

    if (_justCalculated && isDigitOrDot) {
      _expression = '';
    }

    _justCalculated = false;

    _expression = _logic.appendInput(_expression, value);
    notifyListeners();
  }

  void deleteLast() {
    if (_expression.isEmpty) return;
    _expression = _logic.deleteLast(_expression);
    _justCalculated = false;
    notifyListeners();
  }

  void clearExpression() {
    _expression = '';
    _errorMessage = null;
    _justCalculated = false;
    notifyListeners();
  }

  void clearAll() {
    _expression = '';
    _previousResult = '';
    _errorMessage = null;
    _justCalculated = false;
    notifyListeners();
  }

  void calculate() {
    try {
      final result = _logic.calculate(_expression);
      if (result == null) return;
      _previousResult = result.toString();

      historyProvider.add(
        CalculationItem(
          expression: _expression,
          result: _previousResult,
          timestamp: DateTime.now(),
          mode: _mode.toString(),
        ),
      );

      _expression = _previousResult;
      _errorMessage = null;
      _justCalculated = true;
    } catch (e) {
      _errorMessage = 'Error';
      _justCalculated = false;
    }
    notifyListeners();
  }

  void calculateProgrammer() {
    try {
      final parts =
          _expression.trim().split(' ').where((e) => e.isNotEmpty).toList();

      if (parts.isEmpty) {
        return;
      }

      if (parts.length == 1) {
        final value = _programmerLogic.toInt(parts[0], _programmerBase);
        _previousResult = _programmerLogic.fromInt(value, _programmerBase);
      } else if (parts.length == 3) {
        final a = _programmerLogic.toInt(parts[0], _programmerBase);
        final op = parts[1];
        final b = _programmerLogic.toInt(parts[2], _programmerBase);
        final result = _programmerLogic.bitwise(op, a, b);
        _previousResult = _programmerLogic.fromInt(result, _programmerBase);
      } else if (parts.length == 2) {
        final op = parts[0];
        final a = _programmerLogic.toInt(parts[1], _programmerBase);
        final result = _programmerLogic.bitwise(op, a);
        _previousResult = _programmerLogic.fromInt(result, _programmerBase);
      }

      _expression = _previousResult;
      _errorMessage = null;
      _justCalculated = true;
    } catch (e) {
      _errorMessage = 'Error';
      _justCalculated = false;
    }
    notifyListeners();
  }

  void changeProgrammerBase(String base) {
    try {
      if (_expression.isNotEmpty &&
          !_expression.contains(' ') &&
          RegExp(r'^[0-9A-Fa-f]+$').hasMatch(_expression)) {
        final value = _programmerLogic.toInt(_expression, _programmerBase);
        final converted = _programmerLogic.fromInt(value, base);
        _expression = converted;
        _previousResult = converted;
      }
    } catch (_) {}

    _programmerBase = base;
    _errorMessage = null;
    _justCalculated = false;
    notifyListeners();
  }

  void reuseHistory(CalculationItem item) {
    _expression = item.expression;
    _previousResult = item.result;
    _errorMessage = null;
    _justCalculated = false;
    notifyListeners();
  }

  void memoryAdd() {
    final value = double.tryParse(_previousResult);
    if (value == null) return;
    _memory += value;
    _hasMemory = true;
    storageService.saveMemory(_memory);
    notifyListeners();
  }

  void memorySubtract() {
    final value = double.tryParse(_previousResult);
    if (value == null) return;
    _memory -= value;
    _hasMemory = true;
    storageService.saveMemory(_memory);
    notifyListeners();
  }

  void memoryRecall() {
    _expression = _memory.toString();
    _justCalculated = false;
    notifyListeners();
  }

  void memoryClear() {
    _memory = 0.0;
    _hasMemory = false;
    storageService.saveMemory(_memory);
    notifyListeners();
  }
}
