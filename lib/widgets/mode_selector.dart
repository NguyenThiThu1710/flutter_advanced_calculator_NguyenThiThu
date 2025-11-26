import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';
import '../models/calculator_mode.dart';

class ModeSelector extends StatelessWidget {
  const ModeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CalculatorProvider>();
    final mode = provider.mode;

    Widget buildChip(String label, CalculatorMode thisMode) {
      final selected = mode == thisMode;
      return ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => provider.changeMode(thisMode),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          buildChip('Basic', CalculatorMode.basic),
          buildChip('Scientific', CalculatorMode.scientific),
          buildChip('Programmer', CalculatorMode.programmer),
        ],
      ),
    );
  }
}
