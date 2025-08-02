import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

import '../core/theme/app_background_colors.dart';

class NotificationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF181B2B), // Updated color
          title: const Text(
            'Notifications',
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: SafeArea(
          child: Stack(
            children: [
              BackgroundEffect(), // Background layer
              Column(
                children: [
                  const TabBar(
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.grey,
                    labelStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    indicatorColor: Colors.white60,
                    tabs: [
                      Tab(text: 'All'),
                      Tab(text: 'Offers'),
                    ],
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        NotificationList(
                          items: [
                            NotificationCard(hasImage: true, hasButton: true),
                            NotificationCard(),
                            NotificationCard(),
                          ],
                        ),
                        NotificationList(
                          items: [
                            NotificationCard(),
                            NotificationCard(hasButton: true),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}



class NotificationList extends StatelessWidget {
  final List<Widget> items;

  const NotificationList({required this.items});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) => items[index],
    );
  }
}

class NotificationCard extends StatelessWidget {
  final bool hasImage;
  final bool hasButton;

  const NotificationCard({this.hasImage = false, this.hasButton = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF181B2B),
        borderRadius: BorderRadius.circular(14.3),
        border: Border.all(width: 0, color: const Color(0xFF181B2B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Align(
            alignment: Alignment.centerRight,
            child: CircleAvatar(
              radius: 8,
              backgroundColor: Colors.tealAccent,
            ),
          ),
          if (hasImage)
            Container(
              height: 100,
              width: double.infinity,
              margin: const EdgeInsets.only(top: 10, bottom: 10),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          const Text(
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore.',
            style: TextStyle(color: Colors.white),
          ),
          if (hasButton)
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.teal,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () {},
                  child: const Text(
                    'PLAY NOW!',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
