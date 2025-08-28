import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class RadioScreen extends StatefulWidget {
  const RadioScreen({super.key});

  @override
  State<RadioScreen> createState() => _RadioScreenState();
}

class _RadioScreenState extends State<RadioScreen> {
  final AudioPlayer _player = AudioPlayer();
  bool _isPlay = false;
  final String radioUrl =
      "https://backup.qurango.net/radio/abdulbasit_abdulsamad_mojawwad";
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          "assets/images/bg_radio_screen.png",
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ),
        Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: 484, right: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () async {
                      if (_isPlay) {
                        await _player.stop();
                      } else {
                        await _player.play(UrlSource(radioUrl));
                      }
                      setState(() {
                        _isPlay = !_isPlay;
                      });
                    },

                    icon: _isPlay
                        ? Icon(Icons.stop, color: Colors.black, size: 50)
                        : Icon(Icons.play_arrow, color: Colors.black, size: 50),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
