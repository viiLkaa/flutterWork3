import 'package:flutter/material.dart';
import 'welcomeScreen.dart';
class BBScreen extends StatelessWidget {
  final String userName;

  BBScreen({required this.userName});

  void _startOver(BuildContext context){
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => WelcomeScreen()),
          (Route<dynamic> route) => false, // Удаляет все предыдущие маршруты
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Спасибо!'), centerTitle: true),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Спасибо, $userName, за прохождение курса!',
                style: TextStyle(fontSize: 22),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () => _startOver(context),
                child: Text('Начать сначала'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
