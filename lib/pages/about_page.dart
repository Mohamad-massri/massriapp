import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About our Book Store',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Text(
            'This is a simple book store app created with Flutter for '
            'learning purposes. It demonstrates basic concepts like '
            'navigation with go_router, state management with Provider, '
            'and building a responsive UI.',
            style: TextStyle(fontSize: 16),
          ),
          Text(
            'Version: 1.0.0',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
