import 'package:flutter/material.dart';

import 'features/gaming/carrom_new/flame.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CarromGameScreen(),
    );
  }
}