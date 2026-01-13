import 'package:flutter/material.dart';
import 'package:super_eats/screens/splash_screen.dart';
import 'screens/meal_list_screen.dart';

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
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 102, 102, 102),
        ),
      ),
      routes: {'/home': (context) => const MealListView()},

      home: const SplashScreen(),
    );
  }
}
