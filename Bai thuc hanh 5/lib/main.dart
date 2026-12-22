import 'package:flutter/material.dart';
import 'screens/users_screen.dart';

void main() => runApp(const Lab5App());

class Lab5App extends StatelessWidget {
  const Lab5App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài thực hành 5',
      home: const UsersScreen(),
    );
  }
} 