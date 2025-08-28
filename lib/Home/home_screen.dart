import 'package:flutter/material.dart';
import 'package:islami/Hadith/hadith_screen.dart';
import 'package:islami/Quran/quran_screen.dart';
import 'package:islami/Radio/radio_screen.dart';
import 'package:islami/Sebha/sebha_screen.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  List<Widget> screens = [
    QuranScreen(),
    HadithScreen(),
    SebhaScreen(),
    RadioScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xffE2BE7F),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
        showUnselectedLabels: false,
        currentIndex: currentIndex,
        onTap: (value) {
          currentIndex = value;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/icons/quran_logo.png",
              width: 25,
              height: 25,
            ),
            label: "Quran",
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/icons/hadith_logo.png",
              width: 22,
              height: 22,
            ),
            label: "Hadith",
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/icons/sebha_logo.png",
              width: 25,
              height: 25,
            ),
            label: "Sebha",
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/icons/radio_logo.png",
              width: 25,
              height: 25,
            ),
            label: "Radio",
          ),
        ],
      ),
      body: screens[currentIndex],
    );
  }
}
