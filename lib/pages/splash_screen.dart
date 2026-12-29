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
      duration: const Duration(milliseconds: 1200),
    );
    _controller.repeat();
 
    // AUTOMATIC NAVIGATION
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingPage()),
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
            decoration: const BoxDecoration(
              color: Colors.amber,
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
      backgroundColor: const Color(0xFF121F4A),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // CAMERA ICON IN A CIRCLE
            const CircleAvatar(
              radius: 70,
              backgroundColor: Colors.amber,
              child: Icon(
                Icons.camera_alt_outlined,
                size: 80,
                color: Color(0xFF121F4A),
              ),
            ),
            const SizedBox(height: 20),
 
            // GEARSHARE LOGO
            const Text.rich(
              TextSpan(
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                children: [
                  TextSpan(
                    text: 'Gear',
                    style: TextStyle(color: Colors.amber),
                  ),
                  TextSpan(
                    text: 'Share',
                    style: TextStyle(color: Colors.blue),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
 
            // TAGLINE
            const Text(
              'Rent • Lend • Create',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white70,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 30),
 
            // ANIMATED LOADING DOTS
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                animatedDot(0),
                const SizedBox(width: 8),
                animatedDot(1),
                const SizedBox(width: 8),
                animatedDot(2),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
 