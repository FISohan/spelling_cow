class Judge {
  final String word;
  final String userSpelling;

  Judge({required this.word, required this.userSpelling});
  bool isCorrect() {
    final w1 = word.toLowerCase().trim();
    final w2 = userSpelling.toLowerCase().trim();
    return identical(w1, w2);
  }
}
