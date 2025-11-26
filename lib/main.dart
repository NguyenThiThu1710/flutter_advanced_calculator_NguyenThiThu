import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/theme_provider.dart';
import 'providers/history_provider.dart';
import 'providers/calculator_provider.dart';
import 'services/storage_service.dart';
import 'models/calculator_settings.dart';
import 'screens/calculator_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final storage = StorageService();
  final initialSettings = await storage.loadSettings();

  final themeProvider = ThemeProvider(storage);
  await themeProvider.load();

  final historyProvider = HistoryProvider(
    storageService: storage,
    maxSize: initialSettings.historySize,
  );
  await historyProvider.load();

  runApp(
    MyApp(
      storage: storage,
      themeProvider: themeProvider,
      historyProvider: historyProvider,
      initialSettings: initialSettings,
    ),
  );
}

class MyApp extends StatelessWidget {
  final StorageService storage;
  final ThemeProvider themeProvider;
  final HistoryProvider historyProvider;
  final CalculatorSettings initialSettings;

  const MyApp({
    super.key,
    required this.storage,
    required this.themeProvider,
    required this.historyProvider,
    required this.initialSettings,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeProvider>.value(value: themeProvider),
        ChangeNotifierProvider<HistoryProvider>.value(value: historyProvider),
        ChangeNotifierProvider(
          create: (_) => CalculatorProvider(
            storageService: storage,
            historyProvider: historyProvider,
            settings: initialSettings,
          ),
        ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, theme, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Advanced Calculator',
            themeMode: theme.themeMode,
            theme: theme.lightTheme,
            darkTheme: theme.darkTheme,
            home: const CalculatorScreen(),
          );
        },
      ),
    );
  }
}
