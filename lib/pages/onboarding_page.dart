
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121F4A),

      body: SafeArea(
        child: Column(
          children: [

            // SKIP BUTTON

            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignUpPage(),
                    ),
                  );
                },
                child: Text(
                  "Skip",
                  style: TextStyle(color: Colors.amber),
                ),
              ),
            ),

            // ONBOARDING PAGES

            Expanded(
              child: PageView(
                controller: pageController,

                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },

                children: [

                  // PAGE 1

                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.camera_alt_rounded,
                        size: 150,
                        color: Colors.white,
                      ),

                      SizedBox(height: 40),

                      Text(
                        "Discover Equipment",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 20),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 25),
                        child: Text(
                          "Find cameras, drones and creative gear for your next project.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    ],
                  ),

                  // PAGE 2

                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.calendar_month_rounded,
                        size: 150,
                        color: Colors.white,
                      ),

                      SizedBox(height: 40),

                      Text(
                        "Rent with Ease",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 20),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 25),
                        child: Text(
                          "Choose your equipment, select your dates and book your gear effortlessly.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    ],
                  ),

                  // PAGE 3

                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.account_balance_wallet_rounded,
                        size: 150,
                        color: Colors.white,
                      ),

                      SizedBox(height: 40),

                      Text(
                        "Lend and Earn",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 20),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 25),
                        child: Text(
                          "Share your unused equipment and earn money from your gear.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            // PAGE INDICATOR DOTS

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                // FIRST DOT

                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: currentPage == 0
                        ? Colors.amber
                        : Colors.grey,
                    shape: BoxShape.circle,
                  ),
                ),

                SizedBox(width: 8),

                // SECOND DOT

                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: currentPage == 1
                        ? Colors.amber
                        : Colors.grey,
                    shape: BoxShape.circle,
                  ),
                ),

                SizedBox(width: 8),

                // THIRD DOT

                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: currentPage == 2
                        ? Colors.amber
                        : Colors.grey,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),

            SizedBox(height: 40),

            // NEXT BUTTON

            ElevatedButton(
              onPressed: () {
                if (currentPage < 2) {
                  pageController.nextPage(
                    duration: Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                  );
                } else {

                  // NAVIGATE TO SIGNUP PAGE

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignUpPage(),
                    ),
                  );

                }
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
                minimumSize: Size(300, 70),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(40),
                ),
              ),

              child: Text(
                currentPage == 2 ? "Get Started" : "Next",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}