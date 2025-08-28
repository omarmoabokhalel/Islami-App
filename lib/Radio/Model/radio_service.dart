import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:islami/Radio/Model/radio_station.dart';

Future<List<RadioStation>> loadRadios() async {
  final jsonString = await rootBundle.loadString("assets/radio.json");
  final decoded = jsonDecode(jsonString) as Map<String, dynamic>;
  final list = (decoded["radios"] as List)
      .map((e) => RadioStation.fromJson(e as Map<String, dynamic>))
      .toList();
  return list;
}
