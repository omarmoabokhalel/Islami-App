import 'package:flutter/material.dart';
import 'package:islami/Hadith/hadith_details_screen.dart';


class HadithCard extends StatelessWidget {
  final int hadithNumber;

  HadithCard({required this.hadithNumber});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => HadithDetailsScreen(numOfHadith: hadithNumber,)),
          );
        },
        child: Column(
          children: [
            Card(
              color: Colors.transparent,
              elevation: 0,
              margin: EdgeInsets.symmetric(vertical: 1, horizontal: 12),
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "$hadithNumber حديث رقم",
                      style: TextStyle(color: Colors.white, fontSize: 30),
                    ),
                  ],
                ),
              ),
            ),
            Divider(
              color: Color(0xffFFFFFF),
              thickness: 1,
              indent: 60,
              endIndent: 60,
            ),
          ],
        ),
      ),
    );
  }
}
