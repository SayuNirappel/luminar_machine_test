import 'package:flutter/material.dart';
import 'package:luminar_machine_test/view/chat_list.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChatList(),
    );
  }
}
