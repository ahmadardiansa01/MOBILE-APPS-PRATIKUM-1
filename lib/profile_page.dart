import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.red,
      padding: const EdgeInsets.all(20),
      child: const Column(
        children: [
          Icon(
            Icons.pets,
            size: 60,
            color: Colors.yellow,
          ),
          SizedBox(height: 10),
          Text(
            "PROJECT 1",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}