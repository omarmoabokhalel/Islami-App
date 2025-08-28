import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/Core/Colors/app_color.dart';

class HadithDetailsScreen extends StatefulWidget {
  HadithDetailsScreen({super.key, required this.numOfHadith});
  final int numOfHadith;
  @override
  State<HadithDetailsScreen> createState() => _HadithDetailsScreenState();
}

class _HadithDetailsScreenState extends State<HadithDetailsScreen> {
  List<String> hadithData = [];
  @override
  void initState() {
    super.initState();
    loadFile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        iconTheme: IconThemeData(color: AppColor.primaryColor),
        backgroundColor: AppColor.bgColor,
        centerTitle: true,
        title: Text(
          "Hadith ${widget.numOfHadith}",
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
                      "${widget.numOfHadith} الحديث",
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
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: hadithData.isEmpty
                        ? Center(child: CircularProgressIndicator())
                        : SingleChildScrollView(
                            child: Text(
                              hadithData[widget.numOfHadith - 1],
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColor.primaryColor,
                                fontSize: 20,
                              ),
                            ),
                          ),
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
    String content = await rootBundle.loadString("assets/ahadith.txt");
    List<String> data = content.split("#");
    hadithData = data;
    setState(() {});
  }
}
