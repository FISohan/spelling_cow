import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class SpellingPracticeSession extends StatefulWidget {
  final String word;
  final VoidCallback onNext;
  final VoidCallback onPrev;
  final VoidCallback onSubmit;
    final TextEditingController userInput = TextEditingController();

   SpellingPracticeSession({
    super.key,
    required this.word,
    required this.onNext,
    required this.onPrev, 
    required this.onSubmit,
  });

  @override
  State<SpellingPracticeSession> createState() =>
      _SpellingPracticeSessionState();
}

class _SpellingPracticeSessionState extends State<SpellingPracticeSession> {

  final FlutterTts flutterTts = FlutterTts();

  // TTS Settings
  double _pitch = 1.0;
  double _speechRate = 0.5;

  Future<void> _initTts() async {
    await flutterTts.setSpeechRate(_speechRate);
    await flutterTts.setVolume(1.0);
    await flutterTts.setPitch(_pitch);
  }

  Future<void> _updateTtsSettings() async {
    await flutterTts.setPitch(_pitch);
    await flutterTts.setSpeechRate(_speechRate);
  }

  void _showSettingsDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Row(
                children: [
                  Icon(
                    Icons.settings_voice,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 10),
                  const Text('TTS Settings'),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Pitch Slider
                  Row(
                    children: [
                      const Icon(Icons.music_note, size: 20),
                      const SizedBox(width: 8),
                      const Text('Pitch'),
                    ],
                  ),
                  Row(
                    children: [
                      const Text('0.5', style: TextStyle(fontSize: 12)),
                      Expanded(
                        child: Slider(
                          value: _pitch,
                          min: 0.5,
                          max: 2.0,
                          divisions: 15,
                          label: _pitch.toStringAsFixed(1),
                          onChanged: (value) {
                            setDialogState(() {
                              _pitch = value;
                            });
                            setState(() {});
                            _updateTtsSettings();
                          },
                        ),
                      ),
                      const Text('2.0', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Speech Rate Slider
                  Row(
                    children: [
                      const Icon(Icons.speed, size: 20),
                      const SizedBox(width: 8),
                      const Text('Speech Rate'),
                    ],
                  ),
                  Row(
                    children: [
                      const Text('0.0', style: TextStyle(fontSize: 12)),
                      Expanded(
                        child: Slider(
                          value: _speechRate,
                          min: 0.0,
                          max: 1.0,
                          divisions: 10,
                          label: _speechRate.toStringAsFixed(1),
                          onChanged: (value) {
                            setDialogState(() {
                              _speechRate = value;
                            });
                            setState(() {});
                            _updateTtsSettings();
                          },
                        ),
                      ),
                      const Text('1.0', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    setDialogState(() {
                      _pitch = 1.0;
                      _speechRate = 0.5;
                    });
                    setState(() {});
                    _updateTtsSettings();
                  },
                  child: const Text('Reset'),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Done'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  void initState() {
    _initTts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Spelling Practice'),
        centerTitle: true,
        leading: IconButton(onPressed: widget.onSubmit, icon: Icon(Icons.done)),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'TTS Settings',
            onPressed: _showSettingsDialog,
          ),
        ],
      ),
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
                child: TextField(controller: widget.userInput, textAlign: .center),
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
