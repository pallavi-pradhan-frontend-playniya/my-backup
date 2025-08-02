import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class GoogleLoginPage extends StatelessWidget {
  const GoogleLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GOOGLE Login'),
      ),
      body: const Center(
        child: Text('Login using GOOGLE.'),
      ),
    );
  }
}
