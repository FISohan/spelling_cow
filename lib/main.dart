import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:spelling_cow/judge.dart';
import 'package:spelling_cow/result.dart';
import 'package:spelling_cow/spelling_practice_session.dart';
import 'package:spelling_cow/words_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await WordsService.init();
  runApp(
    MaterialApp(scrollBehavior: AppScrollBehavior(), home: const MainApp()),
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
