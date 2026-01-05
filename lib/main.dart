import 'package:expense_tracker/pages/LoginPage.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/services/DatabaseService.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DatabaseService.instance.database;
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(),
      home: LoginPage(),
    );
  }
}



