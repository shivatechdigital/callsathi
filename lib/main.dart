import 'package:flutter/material.dart';

import 'models/call_record.dart';
import 'screens/activity_screen.dart';
import 'screens/call_detail_screen.dart';
import 'screens/home_screen.dart';
import 'screens/paywall_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  runApp(const CallSaathiApp());
}

class CallSaathiApp extends StatelessWidget {
  const CallSaathiApp({super.key});

  @override
  Widget build(BuildContext context) {
    const violet = Color(0xFF8B7CFF);
    return MaterialApp(
      title: 'Call Saathi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: violet,
          brightness: Brightness.dark,
          surface: const Color(0xFF171A2C),
        ),
        scaffoldBackgroundColor: const Color(0xFF0D1020),
        cardTheme: CardThemeData(
          color: const Color(0xFF171A2C),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
            side: const BorderSide(color: Color(0x1FFFFFFF)),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: const Color(0xFF111426),
          indicatorColor: violet.withValues(alpha: 0.2),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            return TextStyle(
              color: states.contains(WidgetState.selected)
                  ? Colors.white
                  : const Color(0xFF8F93A8),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            );
          }),
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontSize: 30,
            height: 1.08,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.7,
          ),
          titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          bodyMedium: TextStyle(
            color: Color(0xFFADB1C4),
            height: 1.45,
            fontSize: 14,
          ),
        ),
      ),
      home: const AppShell(),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;
  bool _assistantPreviewEnabled = true;

  void _openCall(BuildContext context, CallRecord call) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => CallDetailScreen(call: call)),
    );
  }

  void _openPaywall(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const PaywallScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        assistantEnabled: _assistantPreviewEnabled,
        onAssistantChanged: (value) =>
            setState(() => _assistantPreviewEnabled = value),
        onOpenCall: (call) => _openCall(context, call),
        onOpenPaywall: () => _openPaywall(context),
      ),
      ActivityScreen(
        onOpenCall: (call) => _openCall(context, call),
        onOpenPaywall: () => _openPaywall(context),
      ),
      SettingsScreen(onOpenPaywall: () => _openPaywall(context)),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: screens),
      bottomNavigationBar: NavigationBar(
        height: 70,
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.forum_outlined),
            selectedIcon: Icon(Icons.forum_rounded),
            label: 'Calls',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune_rounded),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
