
import 'package:material_ui/material_ui.dart';

import 'login_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {

  // CONTROLLERS

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool hidePassword = true;
  bool hideConfirmPassword = true;

  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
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
                      "Your next project",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "starts here.",
                      style: TextStyle(
                        color: Colors.amber,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // SIGNUP FORM SECTION

              Padding(
                padding: EdgeInsets.all(25),

                child: Form(
                  key: formKey,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        "Create your account",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 8),

                      Text(
                        "Start renting, lending and creating.",
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 14,
                        ),
                      ),

                      SizedBox(height: 30),

                      // FULL NAME

                      Text(
                        "Full name",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),

                      SizedBox(height: 8),

                      TextFormField(
                        controller: nameController,
                        style: TextStyle(color: Colors.white),

                        decoration: InputDecoration(
                          hintText: "Enter your full name",

                          hintStyle: TextStyle(
                            color: Colors.white38,
                          ),

                          prefixIcon: Icon(
                            Icons.person_outline,
                            color: Colors.white54,
                          ),

                          filled: true,
                          fillColor: Color(0xFF172443),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter your name";
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 20),

                      // EMAIL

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

                      SizedBox(height: 20),

                      // PASSWORD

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
                          hintText: "At least 8 characters",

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
                        ),

                        validator: (value) {
                          if (value == null || value.length < 8) {
                            return "Password must have at least 8 characters";
                          }

                          return null;
                        },
                      ),

                      SizedBox(height: 20),

                      // CONFIRM PASSWORD

                      Text(
                        "Confirm password",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),

                      SizedBox(height: 8),

                      TextFormField(
                        controller: confirmPasswordController,
                        obscureText: hideConfirmPassword,
                        style: TextStyle(color: Colors.white),

                        decoration: InputDecoration(
                          hintText: "Repeat your password",

                          hintStyle: TextStyle(
                            color: Colors.white38,
                          ),

                          prefixIcon: Icon(
                            Icons.verified_user_outlined,
                            color: Colors.white54,
                          ),

                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                hideConfirmPassword =
                                    !hideConfirmPassword;
                              });
                            },

                            icon: Icon(
                              hideConfirmPassword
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
                        ),

                        validator: (value) {
                          if (value != passwordController.text) {
                            return "Passwords do not match";
                          }

                          return null;
                        },
                      ),

                      SizedBox(height: 30),

                      // CREATE ACCOUNT BUTTON

                      ElevatedButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {

                            // NAVIGATE TO LOGIN PAGE

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const LoginPage(),
                              ),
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
                              "Create Account",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(width: 15),

                            Icon(Icons.arrow_forward),
                          ],
                        ),
                      ),

                      SizedBox(height: 20),

                      // LOGIN LINK

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          Text(
                            "Already a member?",
                            style: TextStyle(
                              color: Colors.white54,
                            ),
                          ),

                          TextButton(
                            onPressed: () {

                              // NAVIGATE TO LOGIN PAGE

                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const LoginPage(),
                                ),
                              );
                            },

                            child: Text(
                              "Sign in",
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