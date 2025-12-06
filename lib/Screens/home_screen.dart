import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Main Dashboard'),
        backgroundColor: const Color(0xFF17375E),
      ),
      body: const Center(
        child: Text(
          'Welcome to your Lawyer App!',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}