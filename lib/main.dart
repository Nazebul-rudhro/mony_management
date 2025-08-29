import 'package:flutter/material.dart';
import 'package:mony_management/screens/money_management.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MoneyManagement(),
    );
  }

}