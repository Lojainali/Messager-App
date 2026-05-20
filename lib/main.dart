import 'package:flutter/material.dart';
import 'package:messager_app/HomePage.dart';

void main() {
  runApp(const MessagerApp());
}

class MessagerApp extends StatelessWidget {
  const MessagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Homepage(),
    );
  }
}