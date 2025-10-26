import 'package:application/pages/home_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Baloo',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromRGBO(137, 217, 242, 1),
        ),
        useMaterial3: true,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      darkTheme: ThemeData(
        fontFamily: 'Baloo',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromRGBO(137, 217, 242, 1),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        listTileTheme: ListTileThemeData(
          tileColor: Color(0xFF232729),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: BorderSide(width: 0.5, color: Colors.grey.withOpacity(0.3)),
          ),
        ),
        cardTheme: CardThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        appBarTheme: AppBarTheme(
          centerTitle: true,
          // titleTextStyle: TextStyle(fontSize: 17),
        ),
      ),

      themeMode: ThemeMode
          .dark, //This means that when your application is launched, it will automatically use the dark theme.

      home: const HomePage(),
    );
  }
}
