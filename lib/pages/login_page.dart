
import 'package:material_ui/material_ui.dart';

import 'sign_up_page.dart';
import 'dashboard_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  // CONTROLLERS

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool hidePassword = true;

  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0C1635),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // HEADER SECTION

              Container(
                width: double.infinity,
                padding: EdgeInsets.all(25),

                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF121F4A),
                      Color(0xFF243F83),
                    ],
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // BACK BUTTON

                    IconButton(
                      onPressed: () {
                        Navigator.maybePop(context);
                      },
                      icon: Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: 10),

                    // GEARSHARE LOGO

                    Row(
                      children: [
                        Icon(
                          Icons.camera_alt_rounded,
                          color: Colors.white,
                          size: 30,
                        ),

                        SizedBox(width: 10),

                        Text(
                          "Gear",
                          style: TextStyle(
                            color: Colors.amber,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Text(
                          "Share",
                          style: TextStyle(
                            color: Colors.blue,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 25),

                    Text(
                      "Welcome back.",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "Ready to create?",
                      style: TextStyle(
                        color: Colors.amber,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // LOGIN FORM SECTION

              Padding(
                padding: EdgeInsets.all(25),

                child: Form(
                  key: formKey,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        "Sign in",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 8),

                      Text(
                        "Log in to continue your creative journey.",
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 14,
                        ),
                      ),

                      SizedBox(height: 35),

                      // EMAIL FIELD

                      Text(
                        "Email address",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),

                      SizedBox(height: 8),

                      TextFormField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        style: TextStyle(color: Colors.white),

                        decoration: InputDecoration(
                          hintText: "you@example.com",

                          hintStyle: TextStyle(
                            color: Colors.white38,
                          ),

                          prefixIcon: Icon(
                            Icons.email_outlined,
                            color: Colors.white54,
                          ),

                          filled: true,
                          fillColor: Color(0xFF172443),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.amber,
                            ),
                          ),
                        ),

                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter your email";
                          }

                          if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                              .hasMatch(value.trim())) {
                            return "Please enter a valid email";
                          }

                          return null;
                        },
                      ),

                      SizedBox(height: 25),

                      // PASSWORD FIELD

                      Text(
                        "Password",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),

                      SizedBox(height: 8),

                      TextFormField(
                        controller: passwordController,
                        obscureText: hidePassword,
                        style: TextStyle(color: Colors.white),

                        decoration: InputDecoration(
                          hintText: "Enter your password",

                          hintStyle: TextStyle(
                            color: Colors.white38,
                          ),

                          prefixIcon: Icon(
                            Icons.lock_outline,
                            color: Colors.white54,
                          ),

                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                hidePassword = !hidePassword;
                              });
                            },

                            icon: Icon(
                              hidePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: Colors.white54,
                            ),
                          ),

                          filled: true,
                          fillColor: Color(0xFF172443),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.amber,
                            ),
                          ),
                        ),

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter your password";
                          }

                          return null;
                        },
                      ),

                      // FORGOT PASSWORD

                      Align(
                        alignment: Alignment.centerRight,

                        child: TextButton(
                          onPressed: () {
                            // Password reset functionality later
                          },

                          child: Text(
                            "Forgot password?",
                            style: TextStyle(
                              color: Colors.amber,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 20),

                      // SIGN IN BUTTON

                      ElevatedButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {

                            // NAVIGATE TO DASHBOARD

                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const Dashboard(),
                              ),
                              (route) => false,
                            );
                          }
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber,
                          foregroundColor: Color(0xFF121F4A),

                          minimumSize: Size(double.infinity, 60),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Sign In",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(width: 15),

                            Icon(Icons.arrow_forward),
                          ],
                        ),
                      ),

                      SizedBox(height: 30),

                      // DIVIDER

                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: Colors.white24,
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 15,
                            ),

                            child: Text(
                              "OR",
                              style: TextStyle(
                                color: Colors.white54,
                              ),
                            ),
                          ),

                          Expanded(
                            child: Divider(
                              color: Colors.white24,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 25),

                      // GOOGLE SIGN IN BUTTON

                      OutlinedButton(
                        onPressed: () {
                          // Google authentication later
                        },

                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,

                          minimumSize: Size(double.infinity, 55),

                          side: BorderSide(
                            color: Colors.white24,
                          ),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "G",
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(width: 12),

                            Text(
                              "Continue with Google",
                              style: TextStyle(
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 25),

                      // SIGN UP LINK

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account?",
                            style: TextStyle(
                              color: Colors.white54,
                            ),
                          ),

                          TextButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const SignUpPage(),
                                ),
                              );
                            },

                            child: Text(
                              "Sign Up",
                              style: TextStyle(
                                color: Colors.amber,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}