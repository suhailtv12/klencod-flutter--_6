import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/services/storage_service.dart';
import 'core/theme/app_theme.dart';
import 'features/shell/main_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
  runApp(const MiqatProApp());
}

class MiqatProApp extends StatefulWidget {
  const MiqatProApp({super.key});

  @override
  State<MiqatProApp> createState() => _MiqatProAppState();
}

class _MiqatProAppState extends State<MiqatProApp> {
  bool _isDark = StorageService.isDarkMode;

  void _toggleTheme() {
    setState(() => _isDark = !_isDark);
    StorageService.setDarkMode(_isDark);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ميقات | MIQAT PRO',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar', 'SA'),
      supportedLocales: const [Locale('ar', 'SA'), Locale('en', 'US')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      home: MainShell(isDark: _isDark, onToggleTheme: _toggleTheme),
    );
  }
}