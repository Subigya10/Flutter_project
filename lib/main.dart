

import 'package:gearshare/pages/dashboard_page.dart';
import 'package:gearshare/pages/login_page.dart';
import 'package:gearshare/pages/onboarding_page.dart';
import 'package:gearshare/pages/sign_up_page.dart';

import 'package:gearshare/pages/splash_screen.dart';
import 'package:material_ui/material_ui.dart';




void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      // home:SignUpPage()
      home:SplashScreen(),
      // home: const Dashboard(),
      // home:OnboardingPage(),
      // home:LoginPage()
      theme: ThemeData(fontFamily: 'Poppins'),

    );
  }
}