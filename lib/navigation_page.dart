import 'package:flutter/material.dart';
import 'profile_page.dart';
import 'movie_page.dart';
import 'detail_page.dart';

class NavigationPage extends StatelessWidget {
  const NavigationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pet Adopt"),
        backgroundColor: Colors.red,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            ProfilePage(),
            MoviePage(),
            DetailPage(),
          ],
        ),
      ),
    );
  }
}