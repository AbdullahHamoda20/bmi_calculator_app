import 'package:bmiapp/core/utils/app_routes.dart';
import 'package:bmiapp/screens/home_screen.dart';
import 'package:bmiapp/screens/operation_screen.dart';
import 'package:bmiapp/screens/result_screen.dart';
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
      title: 'Bmi App',

      initialRoute: AppRoutes.homeScreen,

      routes: {
        AppRoutes.homeScreen : (context)=>const HomeScreen(),
        AppRoutes.operationScreen : (context)=>const OperationScreen(),
        AppRoutes.resultScreen : (context)=>const ResultScreen(),
      },

    );
  }
}

