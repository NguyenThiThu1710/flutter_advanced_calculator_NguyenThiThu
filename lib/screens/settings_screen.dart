import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/calculator_settings.dart';
import '../providers/theme_provider.dart';
import '../providers/history_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final settings = themeProvider.settings;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          ListTile(title: const Text('Theme')),
          RadioListTile<ThemeOption>(
            title: const Text('System'),
            value: ThemeOption.system,
            groupValue: settings.themeOption,
            onChanged: (v) {
              if (v == null) return;
              themeProvider.updateSettings(
                settings.copyWith(themeOption: v),
              );
            },
          ),
          RadioListTile<ThemeOption>(
            title: const Text('Light'),
            value: ThemeOption.light,
            groupValue: settings.themeOption,
            onChanged: (v) {
              if (v == null) return;
              themeProvider.updateSettings(
                settings.copyWith(themeOption: v),
              );
            },
          ),
          RadioListTile<ThemeOption>(
            title: const Text('Dark'),
            value: ThemeOption.dark,
            groupValue: settings.themeOption,
            onChanged: (v) {
              if (v == null) return;
              themeProvider.updateSettings(
                settings.copyWith(themeOption: v),
              );
            },
          ),

          const Divider(),

          ListTile(
            title: const Text('Decimal precision'),
            subtitle: Text('${settings.decimalPrecision} digits'),
            trailing: DropdownButton<int>(
              value: settings.decimalPrecision,
              items: List.generate(
                9,
                (index) {
                  final value = index + 2;
                  return DropdownMenuItem(
                    value: value,
                    child: Text(value.toString()),
                  );
                },
              ),
              onChanged: (v) {
                if (v == null) return;
                themeProvider.updateSettings(
                  settings.copyWith(decimalPrecision: v),
                );
              },
            ),
          ),

          ListTile(title: const Text('Angle mode')),
          RadioListTile<AngleMode>(
            title: const Text('Degrees'),
            value: AngleMode.deg,
            groupValue: settings.angleMode,
            onChanged: (v) {
              if (v == null) return;
              themeProvider.updateSettings(
                settings.copyWith(angleMode: v),
              );
            },
          ),
          RadioListTile<AngleMode>(
            title: const Text('Radians'),
            value: AngleMode.rad,
            groupValue: settings.angleMode,
            onChanged: (v) {
              if (v == null) return;
              themeProvider.updateSettings(
                settings.copyWith(angleMode: v),
              );
            },
          ),

          const Divider(),

          SwitchListTile(
            title: const Text('Haptic feedback'),
            value: settings.hapticFeedback,
            onChanged: (v) {
              themeProvider.updateSettings(
                settings.copyWith(hapticFeedback: v),
              );
            },
          ),
          SwitchListTile(
            title: const Text('Sound effects'),
            value: settings.soundEffects,
            onChanged: (v) {
              themeProvider.updateSettings(
                settings.copyWith(soundEffects: v),
              );
            },
          ),

          const Divider(),

          ListTile(
            title: const Text('History size'),
            trailing: DropdownButton<int>(
              value: settings.historySize,
              items: const [
                DropdownMenuItem(value: 25, child: Text('25')),
                DropdownMenuItem(value: 50, child: Text('50')),
                DropdownMenuItem(value: 100, child: Text('100')),
              ],
              onChanged: (v) {
                if (v == null) return;
                themeProvider.updateSettings(
                  settings.copyWith(historySize: v),
                );
                context.read<HistoryProvider>().maxSize = v;
              },
            ),
          ),

          ListTile(
            title: const Text(
              'Clear all history',
              style: TextStyle(color: Colors.red),
            ),
            onTap: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (ctx) {
                  return AlertDialog(
                    title: const Text('Clear history'),
                    content: const Text(
                        'Are you sure you want to delete all history?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(false),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(true),
                        child: const Text('Clear'),
                      ),
                    ],
                  );
                },
              );
              if (confirm == true) {
                context.read<HistoryProvider>().clear();
              }
            },
          ),
        ],
      ),
    );
  }
}
