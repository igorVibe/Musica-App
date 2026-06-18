import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const Musicpy());
}

class Musicpy extends StatelessWidget {

  const Musicpy({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner:
          false,

      theme: ThemeData(
        brightness: Brightness.dark,

        scaffoldBackgroundColor: const Color(0xFF121212),

        appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF121212),
       elevation: 0,
        centerTitle: false,
      ),

        colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF1DB954),
         brightness: Brightness.dark,
  ),
),

      home: const HomeScreen(),
    );
  }
}