import 'package:flutter/material.dart';
import '../models/calculation_history.dart';
import '../services/storage_service.dart';

class HistoryProvider extends ChangeNotifier {
  final StorageService storageService;

  List<CalculationItem> _items = [];
  int _maxSize;

  HistoryProvider({
    required this.storageService,
    required int maxSize,
  }) : _maxSize = maxSize;

  List<CalculationItem> get items => List.unmodifiable(_items);

  int get maxSize => _maxSize;

  set maxSize(int value) {
    _maxSize = value;
    if (_items.length > _maxSize) {
      _items = _items.sublist(0, _maxSize);
      storageService.saveHistory(_items);
    }
    notifyListeners();
  }

  Future<void> load() async {
    _items = await storageService.loadHistory();
    if (_items.length > _maxSize) {
      _items = _items.sublist(0, _maxSize);
      await storageService.saveHistory(_items);
    }
    notifyListeners();
  }

  void add(CalculationItem item) {
    _items.insert(0, item);
    if (_items.length > _maxSize) {
      _items = _items.sublist(0, _maxSize);
    }
    storageService.saveHistory(_items);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    storageService.saveHistory(_items);
    notifyListeners();
  }
}
