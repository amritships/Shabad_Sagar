import 'package:flutter/material.dart';
import 'root_page.dart';

void main() {
  runApp(const ShabadSagarApp());
}

class ShabadSagarApp extends StatelessWidget {
  const ShabadSagarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Shabad Sagar",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const RootPage(),   // <- THIS loads first
    );
  }
}
