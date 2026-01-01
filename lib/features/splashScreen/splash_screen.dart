import 'package:flutter/material.dart';

import '../home/view.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override

  void initState(){
    super.initState();
    Future.delayed(
      const Duration(seconds: 3),
    ).then((_) {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => Home(), // Your Home screen widget
          ),
        );
      }
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Color(0xff001F3F),

      body: Center(

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Image.asset("asset/image/splash.png",

            ),

          ],
        ),
      ),


    );
  }
}
