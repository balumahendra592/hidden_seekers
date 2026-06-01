import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'features/game/game_screen.dart';
import 'features/home/home_screen.dart';
import 'features/level_select/level_select_screen.dart';
import 'features/settings/settings_screen.dart';

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (_, __) => const HomeScreen(),
    ),
    GoRoute(
      path: '/levels',
      builder: (_, __) => const LevelSelectScreen(),
    ),
    GoRoute(
      path: '/game/:level',
      builder: (_, state) {
        final level = int.parse(state.pathParameters['level']!);
        return GameScreen(levelNumber: level);
      },
    ),
    GoRoute(
      path: '/settings',
      builder: (_, __) => const SettingsScreen(),
    ),
  ],
);

class HiddenSeekersApp extends StatelessWidget {
  const HiddenSeekersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Hidden Seekers',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE94560),
          surface: Color(0xFF1A1A2E),
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      routerConfig: _router,
    );
  }
}
