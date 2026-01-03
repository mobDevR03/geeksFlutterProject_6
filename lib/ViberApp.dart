// ignore_for_file: file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_application_13_6/HomePage.dart';

class ViberApp extends StatefulWidget {
  const ViberApp({super.key});

  @override
  State<ViberApp> createState() => _ViberAppState();
}

class _ViberAppState extends State<ViberApp> {
  ThemeMode _mode = ThemeMode.dark;

  void _changeTheme(bool isDark) {
    setState(() {
      _mode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Viber',
      debugShowCheckedModeBanner: false,
      themeMode: _mode,

      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorSchemeSeed: Colors.purple,
        appBarTheme: AppBarTheme(
          color: Colors.purple,
        )
      ),

      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.purple
      ),

      home: HomePage(
        isDark: _mode == ThemeMode.dark,
        onThemeChanged: _changeTheme,
      ),
    );
  }
}
