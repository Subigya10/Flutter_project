

import 'package:material_ui/material_ui.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<SignUpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xFF121F4A),
        body: Column(
            children: [
                RichText(text: TextSpan(
                    style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),

                    children: [
                        TextSpan(
                            text: "Gear",
                            style: TextStyle(color: Colors.white)
                        ),
                        TextSpan(
                            text: "Share",
                            style: TextStyle(color: Colors.blue)
                        )
                    ]
                ))
                
               
            ],
        ),
    );
  }
}