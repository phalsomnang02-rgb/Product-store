import 'package:flutter/material.dart';
//import 'package:flutter_application_1/counter_logic.dart';
//import 'package:flutter_application_1/home_screen.dart';
//import 'package:flutter_application_1/theme_logic.dart';
import 'package:form_widgets/counter_logic.dart';
import 'package:form_widgets/home_screen.dart';
import 'package:form_widgets/theme_logic.dart';

import 'package:provider/provider.dart';

import 'main_screen.dart';

class CountApp extends StatelessWidget {
  const CountApp({super.key});

  @override
  Widget build(BuildContext context) {
    bool dark = context.watch<ThemeLogic>().dark;
    Color seedColor = Colors.pink;
    double size = context.watch<CounterLogic>().counter.toDouble();
    Color secondaryColor = Colors.lightGreen;
    Color appBarColor = Colors.pink.shade400;

    return MaterialApp(
      home: MainScreen(), 

      themeMode:dark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(seedColor: seedColor),
        textTheme: TextTheme(
          bodyMedium: TextStyle(fontSize: 18 + size)),

          floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: secondaryColor,
          shape: CircleBorder()
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: appBarColor.withAlpha(200),
          foregroundColor: Colors.white,
        )
  
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.dark,
          ),
        textTheme: TextTheme(
          bodyMedium: TextStyle(fontSize: 18 + size)),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: secondaryColor,
          shape: CircleBorder()
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: appBarColor.withAlpha(250),
          foregroundColor: Colors.white,
        )
        ),
      );
  }
}