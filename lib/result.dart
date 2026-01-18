import 'package:flutter/material.dart';
import 'package:spelling_cow/judge.dart';
import 'package:spelling_cow/main.dart';

class Result extends StatelessWidget {
  final List<Judge> results;
  const Result({super.key, required this.results});

  @override
  Widget build(BuildContext context) {
    final percent = _resultAsPercent();
    final scoreColor = _getScoreColor(percent);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF8F6FF), Color(0xFFE8F4FF), Color(0xFFF0E6FF)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 32),
                // Score Hero Section
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        scoreColor.withOpacity(0.1),
                        scoreColor.withOpacity(0.05),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(
                      color: scoreColor.withOpacity(0.2),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: scoreColor.withOpacity(0.1),
                        blurRadius: 30,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Score with animated appearance
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: percent.toDouble()),
                        duration: const Duration(milliseconds: 1500),
                        curve: Curves.easeOutCubic,
                        builder: (context, value, child) {
                          return ShaderMask(
                            shaderCallback: (bounds) => LinearGradient(
                              colors: [scoreColor, scoreColor.withOpacity(0.7)],
                            ).createShader(bounds),
                            child: Text(
                              "${value.toInt()}%",
                              style: const TextStyle(
                                fontSize: 80,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                height: 1,
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      // Emoji and message
                      Text(
                        _getEmoji(percent),
                        style: const TextStyle(fontSize: 48),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _getEncouragingMessage(percent),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: scoreColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _resultAsText(),
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade700,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                // Results Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF7B2FF7).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.format_list_bulleted_rounded,
                          color: Color(0xFF7B2FF7),
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        "Your Answers",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade800,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                // Results List
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      for (int i = 0; i < results.length; i++)
                        _buildResultCard(results[i], i + 1),
                    ],
                  ),
                ),
                // Practice Again Button
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF7B2FF7), Color(0xFF1CBFFF)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF7B2FF7).withOpacity(0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: FilledButton.icon(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MainApp(),
                          ),
                        );
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                      ),
                      icon: const Icon(Icons.replay_rounded),
                      label: const Text(
                        "Practice Again",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  int _resultAsPercent() {
    final int total = results.length;
    int totalCorrectSpelling = 0;
    for (final result in results) {
      if (result.isCorrect()) {
        totalCorrectSpelling++;
      }
    }
    return ((totalCorrectSpelling / total) * 100).toInt();
  }

  String _resultAsText() {
    final int total = results.length;
    int totalCorrectSpelling = 0;
    for (final result in results) {
      if (result.isCorrect()) {
        totalCorrectSpelling++;
      }
    }
    return "$totalCorrectSpelling out of $total correct";
  }

  Color _getScoreColor(int percent) {
    if (percent >= 80) return const Color(0xFF00D68F);
    if (percent >= 60) return const Color(0xFF1CBFFF);
    if (percent >= 40) return const Color(0xFFFFAA00);
    return const Color(0xFFFF6B6B);
  }

  String _getEmoji(int percent) {
    if (percent >= 100) return "🎉";
    if (percent >= 80) return "🌟";
    if (percent >= 60) return "💪";
    if (percent >= 40) return "📚";
    return "🤔";
  }

  String _getEncouragingMessage(int percent) {
    if (percent >= 100) return "Perfect Score!";
    if (percent >= 80) return "Excellent Work!";
    if (percent >= 60) return "Good Job!";
    if (percent >= 40) return "Keep Practicing!";
    return "Don't Give Up!";
  }

  Widget _buildResultCard(Judge result, int index) {
    final isCorrect = result.isCorrect();
    final statusColor = isCorrect
        ? const Color(0xFF00D68F)
        : const Color(0xFFFF6B6B);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: statusColor.withOpacity(0.3), width: 2),
        boxShadow: [
          BoxShadow(
            color: statusColor.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Number badge
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  "$index",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Word info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    result.word,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Color(0xFF2D2D3A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.keyboard_rounded,
                        size: 14,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        result.userSpelling.isEmpty
                            ? "No answer"
                            : result.userSpelling,
                        style: TextStyle(
                          color: result.userSpelling.isEmpty
                              ? Colors.grey.shade400
                              : statusColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Status icon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isCorrect ? Icons.check_rounded : Icons.close_rounded,
                color: statusColor,
                size: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
