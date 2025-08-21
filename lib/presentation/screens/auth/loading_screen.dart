import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lp_zip_app/presentation/screens/auth/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lp_zip_app/presentation/screens/home/home_screen.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> with TickerProviderStateMixin {
  late final AnimationController _logoController;
  late final Animation<double> _logoAnimation;
  late final AnimationController _textController;
  late final Animation<double> _textFadeAnimation;

  @override
  void initState() {
    super.initState();
    // Logo bounce animation
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _logoAnimation = Tween<double>(begin: 0.9, end: 1.1).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeInOut),
    );
    // Slogan text fade-in animation
    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _textFadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeIn),
    );
    _textController.forward();
    // After a delay, check if user is logged in and navigate accordingly
    Timer(
      const Duration(seconds: 3),
      () {
        // Always route to Login first to enforce the desired flow:
        // Splash -> Login -> Sign Up -> Home(Map)
        // If you want to auto-skip for already signed-in users, restore the previous check.
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (BuildContext context) => const LoginScreen(),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF539DFF), // Blue background from Figma
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated bouncing logo (increased size)
            ScaleTransition(
              scale: _logoAnimation,
              child: Container(
                width: 120, // Increased from 80
                height: 120, // Increased from 80
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24), // Slightly more rounded for larger size
                  boxShadow: [
                    // Glowing effect
                    BoxShadow(
                      color: Colors.white.withOpacity(0.5),
                      blurRadius: 32, // Increased for larger logo
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(
                    Icons.local_gas_station,
                    size: 80, // Increased from 50
                    color: Color(0xFF539DFF),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40), // Slightly more space
            // Animated glowing circular progress indicator
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.7, end: 1.2),
              duration: const Duration(milliseconds: 1200),
              curve: Curves.easeInOut,
              builder: (context, glow, child) {
                return Container(
                  width: 56, // Slightly larger
                  height: 56, // Slightly larger
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.4),
                        blurRadius: 20 * glow,
                        spreadRadius: 3 * glow,
                      ),
                    ],
                  ),
                  child: const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    strokeWidth: 5, // Slightly thicker
                  ),
                );
              },
              onEnd: () {},
            ),
            const SizedBox(height: 40),
            // Fade-in slogan text (increased size)
            FadeTransition(
              opacity: _textFadeAnimation,
              child: const Text(
                '쉽고 빠르고 간편한\n우리 동네 LPG 확인',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Paytone One', // As specified in Figma
                  fontSize: 32, // Increased from 20
                  color: Colors.white,
                  fontWeight: FontWeight.w700, // Bolder
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
} 