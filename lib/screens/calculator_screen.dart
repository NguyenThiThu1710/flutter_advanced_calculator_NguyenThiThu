import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';
import '../providers/history_provider.dart';
import '../widgets/display_area.dart';
import '../widgets/button_grid.dart';
import '../widgets/mode_selector.dart';
import '../models/calculator_mode.dart';
import 'history_screen.dart';
import 'settings_screen.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final calc = context.watch<CalculatorProvider>();
    final historyProvider = context.watch<HistoryProvider>();
    final preview = historyProvider.items.take(3).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced Calculator'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const SettingsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const ModeSelector(),
            Expanded(
              child: GestureDetector(
                onHorizontalDragEnd: (_) => calc.deleteLast(),
                onVerticalDragEnd: (details) {
                  if (details.primaryVelocity != null &&
                      details.primaryVelocity! < 0) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const HistoryScreen(),
                      ),
                    );
                  }
                },
                child: Column(
                  children: [
                    SizedBox(
                      height: 220,
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: DisplayArea(
                              expression: calc.expression,
                              previousResult: calc.previousResult,
                              errorMessage: calc.errorMessage,
                            ),
                          ),
                          if (preview.isNotEmpty)
                            Positioned(
                              left: 24,
                              right: 24,
                              bottom: 8,
                              height: 56,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: preview.length,
                                itemBuilder: (context, index) {
                                  final item = preview[index];
                                  return GestureDetector(
                                    onTap: () {
                                      calc.reuseHistory(item);
                                    },
                                    child: Container(
                                      width: 140,
                                      margin:
                                          const EdgeInsets.only(right: 8),
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .surface,
                                        borderRadius:
                                            BorderRadius.circular(12),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            item.expression,
                                            maxLines: 1,
                                            overflow:
                                                TextOverflow.ellipsis,
                                            style:
                                                const TextStyle(fontSize: 12),
                                          ),
                                          Text(
                                            item.result,
                                            maxLines: 1,
                                            overflow:
                                                TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: const ButtonGrid(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
