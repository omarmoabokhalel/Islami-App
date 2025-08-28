import 'package:flutter/material.dart';
import 'package:islami/Splash/splash_screen.dart';

void main() {
  runApp(Islami());
}

class Islami extends StatelessWidget {
  const Islami({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(fontFamily: "AppFont", useMaterial3: false),
      debugShowCheckedModeBanner: false,
      title: "Islami",
      home: SplashScreen(),
    );
  }
}
