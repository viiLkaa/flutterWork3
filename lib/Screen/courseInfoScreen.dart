import 'package:flutter/material.dart';
import 'quizScreen.dart';

class CourseInfoScreen extends StatelessWidget {
  final String userName;

  CourseInfoScreen({required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('О курсе'), centerTitle: true),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Привет, $userName!', style: TextStyle(fontSize: 22)),
              SizedBox(height: 10),
              Text(
                'Этот курс познакомит вас с основами Flutter.',
                style: TextStyle(fontSize: 18),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                child: Text('Начать тест'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QuizScreen(userName: userName),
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
