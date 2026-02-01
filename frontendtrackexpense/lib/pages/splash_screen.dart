import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:frontendtrackexpense/pages/auth/provider/firebase_auth_controller.dart';
import 'package:frontendtrackexpense/pages/auth/view/sign_in_page.dart';
import 'package:frontendtrackexpense/pages/bottom_navigation/views/bottom_navigation_page.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _logoScale;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<FirebaseAuthController>(
        context,
        listen: false,
      ).loadUserDataIfLoggedIn();
    });

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _logoScale = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    // After animation completes, decide navigation
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        FirebaseAuth.instance.authStateChanges().first.then((user) {
          if (user != null && mounted) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => BottomNavigationPage()),
            );
          } else {
            if (mounted) {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => SignInPage()),
              );
            }
          }
        });
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ScaleTransition(
          scale: _logoScale,
          child: Image.asset(
            "assets/images/trackexpense_splash.png",
            width: 250,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
