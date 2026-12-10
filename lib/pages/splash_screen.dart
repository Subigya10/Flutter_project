import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
  
}

class _SplashScreenState extends State<SplashScreen> 
  with SingleTickerProviderStateMixin{

    late AnimationController _controller;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121F4A),
      
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
        
        children: [
        Icon(Icons.camera_alt_outlined,size: 100,color:Colors.white),
         RichText(text: TextSpan(
          style: TextStyle(
            fontSize: 50,
            fontWeight: FontWeight.bold
          ),
          children: [TextSpan(
            text:"Gear",
            style: TextStyle(color: Colors.amber)
          ),
          TextSpan(
            text:"Share",
            style: TextStyle(color: Colors.blue)
          )
          ],
        
        ),
        ),
        SizedBox(height: 10),
        Text(
          "Rent.Lend.Create",
          style: TextStyle(fontSize: 18,color: Colors.white),
        ),
        SizedBox(height:30),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

          Container(
            width: 10,
            height:10,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle
            ),
          ),
          SizedBox(width: 8),

          Container(width:10,
          height:10,
          decoration: BoxDecoration(
            color:Colors.white,
            shape:BoxShape.circle
          ),),
          SizedBox(width:8),
          Container(width:10,height:10,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle
          ),)
          ],
        )
        
        ],
        ),
      ),
    );
  }
}