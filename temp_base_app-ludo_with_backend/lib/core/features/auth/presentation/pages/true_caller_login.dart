import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TrueCallerLoginPage extends StatelessWidget {
  const TrueCallerLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TRUECALLER Login'),
      ),
      body: const Center(
        child: Text('Login using TRUECALLER.'),
      ),
    );
  }
}
