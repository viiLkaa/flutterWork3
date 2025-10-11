import 'package:flutter/material.dart';
import 'resultScreen.dart';

class QuizScreen extends StatefulWidget {
  final String userName;

  QuizScreen({required this.userName});

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int? _selectedAnswerIndex;

  void _submitAnswer() {
    if (_selectedAnswerIndex != null) {
      bool isCorrect = _selectedAnswerIndex == 1; // Правильный ответ

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            userName: widget.userName,
            isCorrect: isCorrect,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Викторина'), centerTitle: true),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                  'Какой язык используется для разработки Flutter?',
                  style: TextStyle(fontSize: 20)
              ),
              RadioListTile<int>(
                title: Text('Английский'),
                value: 0,
                groupValue: _selectedAnswerIndex,
                onChanged: (value) => setState(() => _selectedAnswerIndex = value),
              ),
              RadioListTile<int>(
                title: Text('Dart'),
                value: 1,
                groupValue: _selectedAnswerIndex,
                onChanged: (value) => setState(() => _selectedAnswerIndex = value),
              ),
              RadioListTile<int>(
                title: Text('Русский'),
                value: 2,
                groupValue: _selectedAnswerIndex,
                onChanged: (value) => setState(() => _selectedAnswerIndex = value),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _selectedAnswerIndex == null ? null : _submitAnswer,
                child: Text('Проверить'),
              ),
            ],
          ),
        )
      ),
    );
  }
}
