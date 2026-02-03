import 'package:flutter/material.dart';
import 'chat_screen.dart';

import 'contact_list_screen.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      primarySwatch: Colors.deepPurple,
      fontFamily: 'Roboto',
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      scaffoldBackgroundColor: Color(0xFF181A2A),
      colorScheme: ColorScheme.dark(
        primary: Colors.deepPurple,
        secondary: Colors.blueAccent,
        brightness: Brightness.dark,
      ),
    ),
    home: ContactListScreen(),
  ));
}
