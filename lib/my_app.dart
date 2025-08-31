import 'package:flutter/material.dart';
import 'package:sqlite_g3/presentation/home.dart';
import 'package:sqlite_g3/resources/app_color.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'Nunito',
        scaffoldBackgroundColor: AppColor.primary,
      ),
      home: MyHomePage(),
    );
  }
}
