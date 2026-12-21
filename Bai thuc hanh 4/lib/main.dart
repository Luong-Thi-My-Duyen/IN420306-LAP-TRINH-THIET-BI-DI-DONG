import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() => runApp(const Lab4App());

class Lab4App extends StatelessWidget {
  const Lab4App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài thực hành 4',
      home: const LoginScreen(),
    );
  }
}