
import 'dart:math';
import 'package:material_ui/material_ui.dart';

import 'onboarding_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  // ANIMATION CONTROLLER

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    // START ANIMATION

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1200),
    );

    _controller.repeat();

    // AUTOMATIC NAVIGATION

    Future.delayed(Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const OnboardingPage(),
        ),
      );
    });
  }

  // RELEASE ANIMATION CONTROLLER

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ANIMATED DOT

  Widget animatedDot(int index) {
    return AnimatedBuilder(
      animation: _controller,

      builder: (context, child) {

        double movement = max(
          0.0,
          sin((_controller.value * 2 * pi) - (index * 0.8)),
        );

        return Transform.translate(
          offset: Offset(0, -movement * 12),

          child: Container(
            width: 10,
            height: 10,

            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121F4A),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            // CAMERA ICON

            Icon(
              Icons.camera_alt_outlined,
              size: 100,
              color: Colors.white,
            ),

            // GEARSHARE LOGO

            RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                ),

                children: [
                  TextSpan(
                    text: "Gear",
                    style: TextStyle(color: Colors.amber),
                  ),

                  TextSpan(
                    text: "Share",
                    style: TextStyle(color: Colors.blue),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10),

            // TAGLINE

            Text(
              "Rent.Lend.Create",
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
              ),
            ),

            SizedBox(height: 30),

            // ANIMATED LOADING DOTS

            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [

                animatedDot(0),

                SizedBox(width: 8),

                animatedDot(1),

                SizedBox(width: 8),

                animatedDot(2),

              ],
            ),
          ],
        ),
      ),
    );
  }
}