import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Support3Page(),
    );
  }
}

class Support3Page extends StatelessWidget {
  const Support3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A2433),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  SizedBox(width: 10),
                  Text(
                    "Login and Registration",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                width: MediaQuery.of(context).size.width / 1,
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF2E5D69),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "See all Articles",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
              const SizedBox(height: 70),
              Container(
                height: 160,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              const SizedBox(height: 20),
              bulletText("Download the Playniya app on your phone."),
              bulletText("Register with your mobile number & OTP."),
              bulletText("Select your match & start playing."),
              const SizedBox(height: 60),
              dummyText(),
              dummyText(highlight: true),
              const SizedBox(height: 10),
              dummyText(highlight: true),
              Row(
                children: [
                  const Text(
                    "Lorem ipsum dolor sit amet, consectetur",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  const Text(
                    " adipiscin",
                    style: TextStyle(color: Color(0xFF418996), fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              const Text(
                "Was this article helpful?",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  feedbackButton("Yes", () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("You clicked Yes!")),
                    );
                  }),
                  const SizedBox(width: 16),
                  feedbackButton("No", () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("You clicked No!")),
                    );
                  }),
                ],
              ),

              const SizedBox(height: 60),
              const Text(
                "Read article",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Please mention your request or complaint details above. A member of our support team will reach to you as soon as possible. "
                "Please mention your request or complaint details above. A member of our support team will reach to you as soon as possible.",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget bulletText(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• ", style: TextStyle(color: Colors.white)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget dummyText({bool highlight = false}) {
    return const Text(
      "Lorem ipsum dolor sit amet, consectetur adipiscin",
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(color: Colors.white, fontSize: 12),
    );
  }

  Widget feedbackButton(String text, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: const Color(0xFF2E5D69),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
        ),
      ),
    );
  }
}
