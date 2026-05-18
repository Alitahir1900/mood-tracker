import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/mood_tracker_screen.dart';
import 'services/mood_storage.dart';
import 'state/mood_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mood Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6E54F8),
          brightness: Brightness.light,
          surface: const Color(0xFFF7F2EA),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F2EA),
        textTheme: GoogleFonts.spaceGroteskTextTheme().apply(
          bodyColor: const Color(0xFF182130),
          displayColor: const Color(0xFF182130),
        ),
        appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent),
        useMaterial3: true,
      ),
      home: const _AppBootstrap(),
    );
  }
}

class _AppBootstrap extends StatefulWidget {
  const _AppBootstrap();

  @override
  State<_AppBootstrap> createState() => _AppBootstrapState();
}

class _AppBootstrapState extends State<_AppBootstrap> {
  late final MoodController _controller;

  @override
  void initState() {
    super.initState();
    _controller = MoodController(MoodStorage())..initialize();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MoodTrackerScreen(controller: _controller);
  }
}
