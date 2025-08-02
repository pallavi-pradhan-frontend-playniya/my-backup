import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home:GettingStartedScreen(),
    );
  }
}


class GettingStartedScreen extends StatelessWidget {
  const GettingStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xF000000),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {},
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Getting Started',
              style: TextStyle(
                color: Colors.white,fontSize: 19.85,
                fontWeight: FontWeight.w600,fontStyle: FontStyle.normal
              ),
            ),
            SizedBox(height: 24),
            sectionTitle("What is Playniya?"),
            sectionDescription(),
            divider(),
            sectionTitle("Login & Registration"),
            sectionDescription(),
            divider(),
            sectionTitle("How to Login via E-Mail"),
            sectionDescription(),
            divider(),
            sectionTitle("I Forgot my Password"),
            sectionDescription(),
            divider(),
            const SizedBox(height: 24),
            Center(
              child: TextButton(
                onPressed: () {},
                child: const Text(
                  'Show More',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  Widget sectionDescription() {
    return const Text(
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      style: TextStyle(
        color: Color(0xFFFFFFFF),
        fontSize: 14,
        height: 1.5,
        letterSpacing: 0.56,fontWeight: FontWeight.w400,
      ),
    );
  }

  Widget divider() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Divider(color: Colors.white54),
    );
  }
}
