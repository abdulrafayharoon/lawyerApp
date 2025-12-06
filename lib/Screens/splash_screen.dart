import 'package:flutter/material.dart';
import 'package:lawyer_app/Screens/splash_screen2.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lawyer App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const SplashScreen(),
    );
  }
}

// --- 1. The Initial Splash Screen (Shows Logo) ---
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Start a timer for 15 seconds (Your original duration)
    Future.delayed(const Duration(seconds: 3), () {
      // *** CHANGE HERE: Navigate to the SecondSplashScreen ***
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const SecondSplashScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF17375E), // Your dark blue color

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Image.asset(
              'assets/images/87c67a7ea3574dbe1ebaef76d5ef1be8209105fa.png',
              width: 400,
              height: 400,
            ),
          ],
        ),
      ),
    );
  }
}