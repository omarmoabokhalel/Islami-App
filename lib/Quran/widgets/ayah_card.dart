import 'package:flutter/material.dart';
import 'package:islami/Core/Colors/app_color.dart';

class AyahCard extends StatelessWidget {
  const AyahCard({super.key, required this.elAyah, required this.numOfAyah});

  final String elAyah;
  final int numOfAyah;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: AppColor.primaryColor, width: 1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(
        "$elAyah [$numOfAyah]",
        style: TextStyle(
          color: AppColor.primaryColor,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
