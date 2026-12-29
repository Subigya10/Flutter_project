import 'package:gearshare/pages/splash_screen.dart';
import 'package:gearshare/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // home:SignUpPage()
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
      // home: const Dashboard(),
      // home:OnboardingPage(),
      // home:LoginPage()
      theme: getApplicationThemeData(),
    );
  }
}
