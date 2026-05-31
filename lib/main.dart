import 'package:flutter/material.dart';
import 'navigation_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pet Adopt',
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      home: const NavigationPage(),
    );
  }
}