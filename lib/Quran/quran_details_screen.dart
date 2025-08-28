import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/Core/Colors/app_color.dart';
import 'package:islami/Quran/widgets/ayah_card.dart';

class QuranDetailsScreen extends StatefulWidget {
  const QuranDetailsScreen({
    super.key,
    required this.appBarTitleEn,
    required this.souraTitleAr,
    required this.surahNumber,
  });
  final String appBarTitleEn;
  final String souraTitleAr;
  final int surahNumber;
  @override
  State<QuranDetailsScreen> createState() => _QuranDetailsScreenState();
}

class _QuranDetailsScreenState extends State<QuranDetailsScreen> {
  @override
  void initState() {
    super.initState();
    loadFile();
  }

  List<String> surah = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        iconTheme: IconThemeData(color: AppColor.primaryColor),
        backgroundColor: AppColor.bgColor,
        centerTitle: true,
        title: Text(
          widget.appBarTitleEn,
          style: TextStyle(
            color: AppColor.primaryColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      backgroundColor: AppColor.bgColor,
      body: Stack(
        children: [
          Image.asset(
            "assets/images/bg_quran_and_hadith_details_screen.png",
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: EdgeInsets.only(bottom: 115),
            child: Column(
              children: [
                SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.souraTitleAr,
                      style: TextStyle(
                        color: AppColor.primaryColor,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 50),

                Expanded(
                  child: ListView.builder(
                    itemBuilder: (context, index) =>
                        AyahCard(elAyah: surah[index], numOfAyah: index + 1),
                    itemCount: surah.length,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void loadFile() async {
    String content = await rootBundle.loadString(
      "assets/Quran/${widget.surahNumber}.txt",
    );
    List<String> data = content.split("\n");
    surah = data;
    setState(() {});
  }
}
