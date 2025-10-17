import 'package:flutter/material.dart';
import 'package:w7/addform.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My App Title',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const Addform(), // เรียกใช้ Addform เป็นหน้าแรก
    );
  }
}
