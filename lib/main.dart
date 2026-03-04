import 'package:flutter/material.dart';
import 'screens/get_started_screen.dart';

void main() {
  runApp(KasirApp());
}

class KasirApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Kasir App",
      theme: ThemeData(
        primaryColor: Colors.indigo,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: GetStartedScreen(),
    );
  }
}