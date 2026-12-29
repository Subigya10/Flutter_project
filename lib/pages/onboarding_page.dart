import 'package:material_ui/material_ui.dart';

import 'sign_up_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  int currentPage = 0;
  final PageController pageController = PageController();

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void openSignUp() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SignUpPage()),
    );
  }

  // One onboarding page
  Widget page(IconData icon, String title, String text) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 100,
          backgroundColor: const Color(0xFF243F83),
          child: Icon(icon, size: 100, color: Colors.amber),
        ),
        const SizedBox(height: 40),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, color: Colors.white70),
          ),
        ),
      ],
    );
  }

  // One dot. The current one is longer.
  Widget dot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: currentPage == index ? 28 : 10,
      height: 10,
      decoration: BoxDecoration(
        color: currentPage == index ? Colors.amber : Colors.grey,
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121F4A),
      body: SafeArea(
        child: Column(
          children: [
            // SKIP BUTTON
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: openSignUp,
                child: const Text(
                  'Skip',
                  style: TextStyle(color: Colors.amber),
                ),
              ),
            ),

            // ONBOARDING PAGES
            Expanded(
              child: PageView(
                controller: pageController,
                onPageChanged: (index) {
                  setState(() => currentPage = index);
                },
                children: [
                  page(
                    Icons.camera_alt_rounded,
                    'Discover Equipment',
                    'Find cameras, drones and creative gear for your next project.',
                  ),
                  page(
                    Icons.calendar_month_rounded,
                    'Rent with Ease',
                    'Choose your equipment, select your dates and book your gear effortlessly.',
                  ),
                  page(
                    Icons.account_balance_wallet_rounded,
                    'Lend and Earn',
                    'Share your unused equipment and earn money from your gear.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // PAGE INDICATOR DOTS
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [dot(0), dot(1), dot(2)],
            ),
            const SizedBox(height: 40),

            // NEXT BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: ElevatedButton(
                onPressed: () {
                  if (currentPage < 2) {
                    pageController.nextPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  } else {
                    openSignUp();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: const Color(0xFF121F4A),
                  minimumSize: const Size(double.infinity, 60),
                  shape: const StadiumBorder(),
                ),
                child: Text(
                  currentPage == 2 ? 'Get Started' : 'Next',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
