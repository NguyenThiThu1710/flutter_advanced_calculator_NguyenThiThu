import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/history_provider.dart';
import '../providers/calculator_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final history = context.watch<HistoryProvider>().items;
    final calc = context.read<CalculatorProvider>();
    final formatter = DateFormat('HH:mm:ss dd/MM');

    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
      ),
      body: ListView.separated(
        itemCount: history.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = history[index];
          return ListTile(
            title: Text(item.expression),
            subtitle: Text(
              '${item.result} • ${formatter.format(item.timestamp)}',
            ),
            onTap: () {
              calc.reuseHistory(item);
              Navigator.pop(context);
            },
          );
        },
      ),
    );
  }
}
