import 'package:book_exchange/screens/shell_screen.dart';
import 'package:flutter/material.dart';

void main() => runApp(const CampusBuddyKictApp());

class CampusBuddyKictApp extends StatelessWidget {
  const CampusBuddyKictApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campus Buddy KICT',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFCB7087)),
        scaffoldBackgroundColor: const Color(0xFFFFF7F8),
      ),
      home: const ShellScreen(),
    );
  }
}
