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
  final phoneController = TextEditingController();
  final cityController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool hidePassword = true;
  bool hideConfirmPassword = true;
 
  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    cityController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
 
  // One shared style for all the text boxes
  InputDecoration boxStyle(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white38),
      prefixIcon: Icon(icon, color: Colors.white54),
      filled: true,
      fillColor: const Color(0xFF172443),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: Colors.amber),
      ),
    );
  }
 
  // The small label above each text box
  Widget label(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Text(text, style: const TextStyle(color: Colors.white)),
    );
  }
 
  // The eye button that shows or hides a password
  Widget eyeButton(bool hidden, VoidCallback onPressed) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(
        hidden ? Icons.visibility_off : Icons.visibility,
        color: Colors.white54,
      ),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0C1635),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // HEADER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(40),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF121F4A), Color(0xFF243F83)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: () => Navigator.maybePop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    const SizedBox(height: 10),
                    const Row(
                      children: [
                        Icon(Icons.camera_alt_rounded,
                            color: Colors.white, size: 30),
                        SizedBox(width: 10),
                        Text('Gear',
                            style: TextStyle(
                                color: Colors.amber,
                                fontSize: 26,
                                fontWeight: FontWeight.bold)),
                        Text('Share',
                            style: TextStyle(
                                color: Colors.blue,
                                fontSize: 26,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 25),
                    const Text('Your next project',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold)),
                    const Text('starts here.',
                        style: TextStyle(
                            color: Colors.amber,
                            fontSize: 30,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
 
              // FORM
              Padding(
                padding: const EdgeInsets.all(25),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Create your account',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 25,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text('Start renting, lending and creating.',
                          style:
                              TextStyle(color: Colors.white54, fontSize: 14)),
                      const SizedBox(height: 10),
 
                      // FULL NAME
                      label('Full name'),
                      TextFormField(
                        controller: nameController,
                        style: const TextStyle(color: Colors.white),
                        decoration: boxStyle(
                            'Enter your full name', Icons.person_outline),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your name';
                          }
                          return null;
                        },
                      ),
 
                      // EMAIL
                      label('Email address'),
                      TextFormField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        style: const TextStyle(color: Colors.white),
                        decoration:
                            boxStyle('you@example.com', Icons.email_outlined),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your email';
                          }
                          if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                              .hasMatch(value.trim())) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
 
                      // PHONE NUMBER
                      label('Phone number'),
                      TextFormField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        style: const TextStyle(color: Colors.white),
                        decoration:
                            boxStyle('98XXXXXXXX', Icons.phone_outlined),
                        validator: (value) {
                          if (value == null ||
                              !RegExp(r'^[0-9]{10}$').hasMatch(value.trim())) {
                            return 'Please enter a 10 digit number';
                          }
                          return null;
                        },
                      ),
 
                      // GENDER
                      label('Gender'),
                      DropdownButtonFormField<String>(
                        dropdownColor: const Color(0xFF172443),
                        style: const TextStyle(color: Colors.white),
                        hint: const Text('Select gender',
                            style: TextStyle(color: Colors.white38)),
                        decoration: boxStyle('', Icons.wc),
                        items: const [
                          DropdownMenuItem(
                              value: 'Female', child: Text('Female')),
                          DropdownMenuItem(value: 'Male', child: Text('Male')),
                          DropdownMenuItem(
                              value: 'Other', child: Text('Other')),
                        ],
                        onChanged: (value) {},
                        validator: (value) {
                          if (value == null) {
                            return 'Please select your gender';
                          }
                          return null;
                        },
                      ),
 
                      // CITY
                      label('City'),
                      TextFormField(
                        controller: cityController,
                        style: const TextStyle(color: Colors.white),
                        decoration: boxStyle(
                            'Enter your city', Icons.location_on_outlined),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your city';
                          }
                          return null;
                        },
                      ),
 
                      // PASSWORD
                      label('Password'),
                      TextFormField(
                        controller: passwordController,
                        obscureText: hidePassword,
                        style: const TextStyle(color: Colors.white),
                        decoration: boxStyle(
                                'At least 8 characters', Icons.lock_outline)
                            .copyWith(
                          suffixIcon: eyeButton(hidePassword, () {
                            setState(() => hidePassword = !hidePassword);
                          }),
                        ),
                        validator: (value) {
                          if (value == null || value.length < 8) {
                            return 'Password must have at least 8 characters';
                          }
                          return null;
                        },
                      ),
 
                      // CONFIRM PASSWORD
                      label('Confirm password'),
                      TextFormField(
                        controller: confirmPasswordController,
                        obscureText: hideConfirmPassword,
                        style: const TextStyle(color: Colors.white),
                        decoration: boxStyle('Repeat your password',
                                Icons.verified_user_outlined)
                            .copyWith(
                          suffixIcon: eyeButton(hideConfirmPassword, () {
                            setState(() =>
                                hideConfirmPassword = !hideConfirmPassword);
                          }),
                        ),
                        validator: (value) {
                          if (value != passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 30),
 
                      // CREATE ACCOUNT BUTTON
                      ElevatedButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginPage(),
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber,
                          foregroundColor: const Color(0xFF121F4A),
                          minimumSize: const Size(double.infinity, 60),
                          shape: const StadiumBorder(),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Create Account',
                                style: TextStyle(
                                    fontSize: 17, fontWeight: FontWeight.bold)),
                            SizedBox(width: 15),
                            Icon(Icons.arrow_forward),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
 
                      // LOGIN LINK
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('Already a member?',
                              style: TextStyle(color: Colors.white54)),
                          TextButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const LoginPage(),
                                ),
                              );
                            },
                            child: const Text('Sign in',
                                style: TextStyle(
                                    color: Colors.amber,
                                    fontWeight: FontWeight.bold)),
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
 