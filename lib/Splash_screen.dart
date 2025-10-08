// splash_screen.dart
import 'package:flutter/material.dart';
import 'mainscreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _leftDoorAnimation;
  late Animation<double> _rightDoorAnimation;
  late Animation<double> _logoAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000), // smoother
      vsync: this,
    );

    // Left door slides left
    _leftDoorAnimation = Tween<double>(begin: 0, end: -1).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.5, curve: Curves.easeInOut)),
    );

    // Right door slides right
    _rightDoorAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.5, curve: Curves.easeInOut)),
    );

    // Logo fades and scales in after doors open
    _logoAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.5, 1.0, curve: Curves.easeOut)),
    );

    // Start animation
    _controller.forward().then((_) {
      // Navigate to MainScreen after animation
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => const MainScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0066FF), Color(0xFF000000)],
          ),
        ),
        child: Stack(
          children: [
            // Left door
            AnimatedBuilder(
              animation: _leftDoorAnimation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(screenWidth * _leftDoorAnimation.value, 0),
                  child: Container(
                    width: screenWidth / 2,
                    height: double.infinity,
                    color: Colors.black,
                  ),
                );
              },
            ),

            // Right door
            AnimatedBuilder(
              animation: _rightDoorAnimation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(screenWidth * _rightDoorAnimation.value, 0),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      width: screenWidth / 2,
                      height: double.infinity,
                      color: Colors.black,
                    ),
                  ),
                );
              },
            ),

            // Logo
            Center(
              child: AnimatedBuilder(
                animation: _logoAnimation,
                builder: (context, child) {
                  return Opacity(
                    opacity: _logoAnimation.value,
                    child: Transform.scale(
                      scale: _logoAnimation.value,
                      child: Image.asset(
                        'assets/icons/logo.png',
                        width: 120,
                        height: 120,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
