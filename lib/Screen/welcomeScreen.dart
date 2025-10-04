import 'package:flutter/material.dart';
import 'courseInfoScreen.dart';

class WelcomeScreen extends StatefulWidget {
  @override
  _WelcomeScreenState createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final TextEditingController _controller = TextEditingController();

  void _goToCourseInfo() {
    if (_controller.text.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CourseInfoScreen(userName: _controller.text),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Добро пожаловать'), centerTitle: true),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Введите ваше имя ', style: TextStyle(fontSize: 18)),
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 300),
                child: TextField(controller: _controller),
              ),
              SizedBox(height: 20),
              ElevatedButton(onPressed: _goToCourseInfo, child: Text('Далее'))
            ],
          ),
        )
      ),
    );
  }
}
