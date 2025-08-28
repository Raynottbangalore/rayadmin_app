import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:raynottadmin/email_authentication/screeens/loginpage1.dart';

void main() {
  runApp(MaterialApp(
    home: Splashscreen(),
  ));
}

class Splashscreen extends StatefulWidget {
  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    Timer(Duration(seconds: 3), () {
     Navigator.push(
         context, MaterialPageRoute(builder: (context) => Loginpage()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
           image: DecorationImage(image: AssetImage("assets/images/graduation.jpg"),fit: BoxFit.cover))
        ),
            BackdropFilter(filter: ImageFilter.blur(sigmaX: 1,sigmaY: 1),child:
            Container(
              color: Colors.black.withOpacity(0.6),
            ),
            ),
            Center(child:
            Text(
              "R A Y N O T T",
              style: TextStyle(fontFamily: "Lora",
                  fontSize: 32,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),
            )
            )
          ],
        ),
    );
  }
}

