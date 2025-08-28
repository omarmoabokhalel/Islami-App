import 'package:flutter/material.dart';

class SebhaScreen extends StatefulWidget {
  const SebhaScreen({super.key});

  @override
  State<SebhaScreen> createState() => _SebhaScreenState();
}

class _SebhaScreenState extends State<SebhaScreen> {
  int count = 0;
  double turns = 0.0;

  void rotate() {
    turns += 0.033;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          "assets/images/bg_sebha_screen.png",
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ),
        Padding(
          padding: EdgeInsets.only(top: 185),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "سبح اسم ربك الاعلى",
                    style: TextStyle(color: Colors.white, fontSize: 33),
                  ),
                ],
              ),
              SizedBox(height: 15),

              Stack(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 182),
                    child: Image.asset(
                      "assets/images/sebha_1.png",
                      width: 78,
                      height: 90,
                    ),
                  ),

                  Stack(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 80),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AnimatedRotation(
                              turns: turns,
                              duration: Duration(milliseconds: 500),
                              child: Image.asset(
                                "assets/images/sebha_2.png",
                                width: 360,
                                height: 370,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: 220),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Column(
                              children: [
                                TextButton(
                                  onPressed: () {
                                    count++;
                                    rotate();
                                    setState(() {});
                                  },
                                  onLongPress: () {
                                    count = 0;
                                    turns = 0;
                                    setState(() {});
                                  },
                                  child: Text(
                                    count.toString(),
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 40,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
