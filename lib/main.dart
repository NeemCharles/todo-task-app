import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:task_app/presentation/home_screen/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var path = Directory.systemTemp.path;
  Hive.init(path);
  await Hive.openBox('todoBox');
  runApp(
    TodoApp(),
  );
}


class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo App',
      theme: ThemeData(
        primaryColor: const Color(0xFF007D88),
        scaffoldBackgroundColor: const Color(0xFFF7F8FA),
        fontFamily: 'Manrope',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF007D88), primary: const Color(0xFF007D88)),
        useMaterial3: true,
      ),
      home: const TodoHomeScreen(),
    );
  }
}





