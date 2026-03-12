import 'package:flutter/material.dart';
import 'dart:async';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _controller.forward();

    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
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
    return Scaffold(
      backgroundColor: Colors.orange,
      body: FadeTransition(
        opacity: _animation,
        child: Stack(
          children: [

            /// small icons in background
            Positioned(
              top: 120,
              left: 40,
              child: Icon(Icons.plumbing, size: 40, color: Colors.black87),
            ),
            Positioned(
              top: 200,
              right: 50,
              child: Icon(Icons.handyman, size: 40, color: Colors.black87),
            ),
            Positioned(
              bottom: 200,
              left: 60,
              child: Icon(Icons.electrical_services, size: 40, color: Colors.black87),
            ),
            Positioned(
              bottom: 120,
              right: 70,
              child: Icon(Icons.format_paint, size: 40, color: Colors.black87),
            ),

            /// center content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [

                  Icon(
                    Icons.engineering,
                    size: 140,
                    color: Colors.black,
                  ),

                  SizedBox(height: 25),

                  Text(
                    "Labour Connector",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Find Workers Near You",
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}