import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spelling_cow/judge.dart';
import 'package:spelling_cow/result.dart';
import 'package:spelling_cow/spelling_practice_session.dart';
import 'package:spelling_cow/words_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await WordsService.init();
  runApp(
    MaterialApp(
      scrollBehavior: AppScrollBehavior(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7B2FF7),
          brightness: Brightness.light,
          primary: const Color(0xFF7B2FF7),
          secondary: const Color(0xFF1CBFFF),
          tertiary: const Color(0xFFFF6B6B),
          surface: const Color(0xFFF8F6FF),
        ),
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF2D2D3A),
          ),
          iconTheme: const IconThemeData(color: Color(0xFF7B2FF7)),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            textStyle: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 20,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(color: Colors.grey.shade200, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: Color(0xFF7B2FF7), width: 2),
          ),
        ),
      ),
      home: const MainApp(),
    ),
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final int _sessionSize = 5;
  List<SpellingPracticeSession> _sessions = [];
  final PageController _pageController = PageController(keepPage: false);
  @override
  void initState() {
    super.initState();
    final List<String> randomWords = WordsService().getRandomWords(
      _sessionSize,
    );

    _sessions = randomWords
        .map(
          (word) => SpellingPracticeSession(
            word: word,
            onNext: _goToNextPage,
            onPrev: _goToPreviousPage,
            onSubmit: _onSubmit,
          ),
        )
        .toList();
  }

  void _onSubmit() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (BuildContext context) => Result(
          results: _sessions
              .map((s) => Judge(word: s.word, userSpelling: s.userInput.text))
              .toList(),
        ),
      ),
    );
  }

  void _goToNextPage() {
    _pageController.nextPage(
      duration: Duration(milliseconds: 500),
      curve: Curves.ease,
    );
  }

  void _goToPreviousPage() {
    _pageController.previousPage(
      duration: Duration(milliseconds: 500),
      curve: Curves.ease,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageView(
      scrollDirection: .horizontal,
      controller: _pageController,
      children: [..._sessions],
    );
  }
}

// Source - https://stackoverflow.com/a
// Posted by amir_a14, modified by community. See post 'Timeline' for change history
// Retrieved 2026-01-17, License - CC BY-SA 4.0

class AppScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
  };
}
