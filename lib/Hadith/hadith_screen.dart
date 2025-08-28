import 'package:flutter/material.dart';
import 'package:islami/Hadith/widgets/hadith_card.dart';

class HadithScreen extends StatelessWidget {
   HadithScreen({super.key});
  final List<int> numbersOfAhadith = List.generate(50, (index) => index + 1);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          "assets/images/bg_quran_and_hadith_screen.png",
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ),
        Padding(
          padding: EdgeInsetsGeometry.only(top: 150),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/icons/hadith_icon.png",
                    width: 167,
                    height: 210,
                  ),
                ],
              ),
              SizedBox(height: 30),
              Expanded(
                child: ListView.builder(
                  itemBuilder: (context, index) => HadithCard(hadithNumber: numbersOfAhadith[index]),
                  itemCount: numbersOfAhadith.length,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
