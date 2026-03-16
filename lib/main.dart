import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sliders_new/theme/theme.dart';
import 'game_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Sliders Gaming',
      theme: buildAppTheme(),
      home: GamePage(title: 'סלידרס'),
      debugShowCheckedModeBanner: false,
    );
  }
}