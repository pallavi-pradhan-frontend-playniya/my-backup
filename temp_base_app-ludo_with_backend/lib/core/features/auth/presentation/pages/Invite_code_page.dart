import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class InviteCodePage extends StatelessWidget {
  const InviteCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Invite Code'),
      ),
      body: const Center(
        child: Text('Enter your invite code here.'),
      ),
    );
  }
}
