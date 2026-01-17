import 'dart:math';

import 'package:flutter/services.dart';

class WordsService {
  static List<String>? _allWords;

  static Future<void> init() async {
    try {
      //Load text file
      final String fileContent = await rootBundle.loadString(
        "assets/words.txt",
      );
      // Spilt
      _allWords = fileContent
          .split('\n')
          .map((w) => w.trim())
          .where((w) => w.isNotEmpty)
          .toList();
      print("Loaded ${_allWords!.length} words");
    } catch (e) {
      throw Exception(e);
    }
  }

   List<String> getRandomWords(int size) {
    final shuffledList = List<String>.from(_allWords!)..shuffle(Random());
    return shuffledList.take(size).toList();
  }

}
