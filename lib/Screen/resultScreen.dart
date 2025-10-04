import 'package:flutter/material.dart';
import 'bbScreen.dart';

class ResultScreen extends StatelessWidget {
  final String userName;
  final bool isCorrect;

  ResultScreen({required this.userName, required this.isCorrect});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Результат'), centerTitle: true),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                isCorrect ? 'Правильно!' : 'Неправильно',
                style: TextStyle(fontSize: 24, color: isCorrect ? Colors.green : Colors.red),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text('Закончить'),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BBScreen(userName: userName),
                    ),
                  );
                },
              )
            ],
          ),
        )
      ),
    );
  }
}
