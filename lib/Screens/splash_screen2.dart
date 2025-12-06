import 'package:flutter/material.dart';
import 'package:lawyer_app/Screens/profile_screen.dart';

import 'home_screen.dart';

// NOTE: You will need to import your actual HomeScreen here
// import 'home_screen.dart';

class SecondSplashScreen extends StatefulWidget {
  const SecondSplashScreen({super.key});

  @override
  State<SecondSplashScreen> createState() => _SecondSplashScreenState();
}

class _SecondSplashScreenState extends State<SecondSplashScreen> {
  @override
  void initState() {
    super.initState();
    // Start a timer for a shorter duration (e.g., 3 seconds)
    Future.delayed(const Duration(seconds: 3), () {
      // Final Destination: Navigate to the HomeScreen
      // *** UNCOMMENTED NAVIGATION CODE ***
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          // Ensure HomeScreen is defined/imported for this to work
          builder: (context) => const SelectRoleScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    // --- CONVERSION FROM FIGMA CSS/LAYOUT ---
    return Scaffold(
      // 1. Screen Background: background: #17375E;
      backgroundColor: const Color(0xFF17375E),

      // 2. Use a Stack for absolute positioning
      body: Stack(
        children: [
          // 3. Text Element Positioning and Styling
          // position: absolute; left: 29px; top: 389px;
          Positioned(
            left: 29.0,
            top: 389.0,
            child: const Text(
              'WELCOME!', // Text content based on the context
              style: TextStyle(
                // font-family: 'Inter'; font-weight: 700;
                fontWeight: FontWeight.w700,
                // font-size: 60px;
                fontSize: 60.0,
                // color: #FFFFFF;
                color: Colors.white,
                // Note: Flutter handles line-height (73px) automatically
                // based on font size and line-height property (which defaults nicely).
              ),
            ),
          ),
        ],
      ),
    );
  }
}
