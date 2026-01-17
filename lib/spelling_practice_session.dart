import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class SpellingPracticeSession extends StatefulWidget {
  final String word;
  final VoidCallback onNext;
  final VoidCallback onPrev;

  const SpellingPracticeSession({
    super.key,
    required this.word,
    required this.onNext,
    required this.onPrev,
  });

  @override
  State<SpellingPracticeSession> createState() =>
      _SpellingPracticeSessionState();
}

class _SpellingPracticeSessionState extends State<SpellingPracticeSession> {
  final TextEditingController userInput = TextEditingController();

  final FlutterTts flutterTts = FlutterTts();
  Future<void> _initTts() async {
    await flutterTts.setSpeechRate(0.5); // Speed: 0.0 to 1.0
    await flutterTts.setVolume(1.0); // Volume: 0.0 to 1.0
    await flutterTts.setPitch(1.0); // Pitch: 0.5 to 2.0
  }

  @override
  void initState() {
    _initTts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: .spaceEvenly,
        mainAxisSize: .max,
        children: [
          Spacer(),
          Column(
            spacing: 5,
            children: [
              SizedBox(
                width: 100,
                height: 100,
                child: IconButton.filledTonal(
                  onPressed: () async {
                    await flutterTts.speak(widget.word);
                  },
                  icon: Icon(Icons.volume_up, size: 30),
                ),
              ),
              Text("TAP TO LISTEN."),
            ],
          ),
          Column(
            children: [
              Padding(  
                padding: const EdgeInsets.all(20.0),
                child: TextField(controller: userInput, textAlign: .center),
              ),
              Text("Spell the word(${widget.word}) you heard"),
            ],
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              mainAxisAlignment: .spaceAround,
              children: [
                SizedBox(
                  width: 140,
                  child: FilledButton(
                    onPressed: widget.onPrev,
                    child: Text("Previous"),
                  ),
                ),
                SizedBox(
                  width: 140,
                  child: FilledButton(
                    onPressed: widget.onNext,
                    child: Text("Next"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
