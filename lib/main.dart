import 'package:flutter/material.dart';
import 'AdvancedAPIImplementation/Views/signupScreen.dart';
import 'AdvancedAPIImplementation/Views/signupview.dart';
import 'BaseAPIImplementation/screens/productsScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: forms(),
    );
  }
}
