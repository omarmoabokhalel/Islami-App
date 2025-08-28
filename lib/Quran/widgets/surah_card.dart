import 'package:flutter/material.dart';
import 'package:islami/Quran/quran_details_screen.dart';

class SurahCard extends StatelessWidget {
  final String surahNameEn;
  final String surahNameAr;
  final int ayahCount;
  final int surahNumber;

  SurahCard({
    required this.surahNameEn,
    required this.surahNameAr,
    required this.ayahCount,
    required this.surahNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => QuranDetailsScreen(appBarTitleEn: surahNameEn,souraTitleAr:surahNameAr ,surahNumber: surahNumber,)),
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
                  children: [
                    // رقم السورة جوه أيقونة
                    Container(
                      padding: EdgeInsets.only(
                        top: 10,
                        left: 5,
                        right: 10,
                        bottom: 10,
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Image.asset(
                            "assets/icons/sura_number.png",
                            width: 40,
                            height: 40,
                          ),
                          Text(
                            surahNumber.toString(),
                            style: TextStyle(color: Colors.white, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12),
                    // الاسم بالانجليزي + عدد الآيات
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            surahNameEn,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "$ayahCount Verses",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // الاسم بالعربي
                    Text(
                      surahNameAr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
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
