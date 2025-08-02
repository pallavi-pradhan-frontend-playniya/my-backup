import 'package:flutter/material.dart';
import '../routes/route_names.dart';
import 'app_home_screen.dart';

class ReferAndEarnScreen extends StatelessWidget {
  const ReferAndEarnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1221),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with Back Button
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const HomePage()),
                      );
                    },
                  ),
                  const Text(
                    'Refer and Earn',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(flex: 2),
                ],
              ),
              const SizedBox(height: 16),

              // Invite & Earn Big Banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 40),
                decoration: BoxDecoration(
                  color: const Color(0xFF50AABF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Center(
                  child: Text(
                    'INVITE &\nEARN BIG',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Referral Code
              const Center(
                child: Text(
                  'Your Referral Code - 234XYZS',
                  style: TextStyle(
                    color: Color(0xFF50AABF),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Earnings Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF50AABF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Your Earnings: ₹XX\nMy referrals: XX',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF50AABF),
                      ),
                      onPressed: () {},
                      child: const Text('INVITE NOW'),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // My Referred Users
              const Text(
                'My Referred Users',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(4, (index) {
                  final isRegistered = index < 2;
                  return Container(
                    width: MediaQuery.of(context).size.width / 2 - 24,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF50AABF),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Amit Sharma',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            if (isRegistered)
                              const Icon(Icons.bookmark_added, color: Colors.yellow)
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Status: ${isRegistered ? 'Registered' : 'Pending'}',
                          style: const TextStyle(color: Colors.white),
                        ),
                        const Text(
                          'Date: 20 Mar 2025',
                          style: TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              'View Details',
                              style: TextStyle(
                                color: Colors.white,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                            Icon(Icons.card_giftcard, color: Colors.purple),
                          ],
                        )
                      ],
                    ),
                  );
                }),
              ),
              const SizedBox(height: 24),

              // Top Earners Leaderboard
              const Text(
                'Top Earners Leaderboard',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'See who’s earning the most from referrals!',
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 12),

              // Leaderboard Cards
              Column(
                children: [
                  leaderboardItem('AMIT SHARMA', '8,00,000', 1),
                  leaderboardItem('ROHIT AGRAWAL', '8,00,000', 2),
                  leaderboardItem('PRIYA SHARMA', '8,00,000', 3),
                ],
              ),
              const SizedBox(height: 16),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF50AABF),
                  ),
                  onPressed: () {},
                  child: const Text('VIEW ALL TOP EARNERS'),
                ),
              ),
              const SizedBox(height: 24),

              // Earnings Table
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1C2035),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Expanded(child: Text('Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                        Expanded(child: Text('Earning', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                        Expanded(child: Text('Rank', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                      ],
                    ),
                    const Divider(color: Colors.white24),
                    leaderboardRow('Aniket', '5,00,000', '1000'),
                    leaderboardRow('Kanika', '1,00,000', '2000'),
                    leaderboardRow('Ankit', '99,000', '2001'),
                    leaderboardRow('Aniket', '50,000', '3000'),
                    leaderboardRow('Aniket', '10,000', '4000'),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              InkWell(
                onTap: () {

                    Navigator.pushNamed(context, RouteNames.HowItWorksScreen);

                },
                borderRadius: BorderRadius.circular(12), // for ripple effect matching the container
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1C2035),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'How It Works?',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }

  Widget leaderboardItem(String name, String earning, int rank) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF404659),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: Colors.amber,
            child: Text(
              '$rank',
              style: const TextStyle(color: Colors.black),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(color: Colors.white),
            ),
          ),
          Text(
            'Earnings : $earning',
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget leaderboardRow(String name, String earning, String rank) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Expanded(child: Text(name, style: const TextStyle(color: Colors.white))),
          Expanded(child: Text(earning, style: const TextStyle(color: Colors.white))),
          Expanded(child: Text(rank, style: const TextStyle(color: Colors.white))),
        ],
      ),
    );
  }
}
