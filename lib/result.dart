import 'package:flutter/material.dart';
import 'package:spelling_cow/judge.dart';
import 'package:spelling_cow/main.dart';

class Result extends StatelessWidget {
  final List<Judge> results;
  const Result({super.key, required this.results});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text(
            "${_resultAsPercent().toString()}%",
            style: TextStyle(fontSize: 60),
          ),
          Text(_resultAsText(), style: TextStyle(fontSize: 15)),
          Expanded(
            child: ListView(
              children: results.map((r) => _buildListTile(r)).toList(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(28.0),
            child: SizedBox(
              width: 200,
              child: FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,  
                    MaterialPageRoute(builder: (context) => MainApp()),
                  );
                },
                child: Text("Practice Again"),
              ),
            ),
          ),
        ],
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
    return "$totalCorrectSpelling out of $total correct.";
  }

  Container _buildListTile(Judge result) {
    return Container(
      decoration: BoxDecoration(color: Colors.black12),
      margin: EdgeInsets.all(8),
      child: ListTile(
        trailing: result.isCorrect()
            ? Icon(Icons.done, color: Colors.green)
            : Icon(Icons.cancel_outlined, color: Colors.red),
        title: Wrap(
          crossAxisAlignment: .center,
          spacing: 5,
          children: [
            Text(result.word),
            Icon(Icons.circle, size: 5),
            Text(
              result.userSpelling.isEmpty ? "[No Input]" : result.userSpelling,
              style: TextStyle(
                color: result.isCorrect() ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
