import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../routes/route_names.dart';
import 'balance_card.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF1C1B2D),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            height: 160,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF418996), Color(0xFF30294F)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, RouteNames.ProfilePage);
                    },
                    child: const CircleAvatar(
                      radius: 24,
                      backgroundColor: Colors.grey,
                      child: Text("PN", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "PLAYNIYA",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const BalanceCard(),
          const SizedBox(height: 12),

          // CHAT
          _drawerTile(
            Icons.chat_bubble,
            "chart".tr(),
            onTap: () {
              Navigator.pushNamed(context, RouteNames.chatScreen);
            },
          ),

          // Grouped Items
          _drawerGroup([
            _drawerTile(
              Icons.emoji_events,
              "Winners".tr(),
              onTap: () {
                Navigator.pushNamed(context, RouteNames.winnersScreen);
              },
            ),
            _drawerTile(
              Icons.person_outline,
              "My_Info_&_Settings".tr(),
              onTap: () {},
            ),
            _drawerTile(
              Icons.menu_book,
              "How_To_Play".tr(),
              onTap: () {
                Navigator.pushNamed(context, RouteNames.howToPlay);
              },
            ),
            _drawerTile(
              Icons.verified_user,
              "Responsible_Play".tr(),
              onTap: () {
                Navigator.pushNamed(context, RouteNames.responsiblePlay);
              },
            ),
            _drawerTile(
              Icons.more_horiz,
              "More".tr(),
              onTap: () {
                Navigator.pushNamed(context, RouteNames.moreOptions);
              },
            ),
          ]),
          const SizedBox(height: 8),

          // Help & Support
          _drawerTile(
            Icons.support_agent,
            "24x7_Help_and_Support".tr(),
            onTap: () {
              Navigator.pushNamed(context, RouteNames.supportScreen);
            },
          ),

          const Padding(
            padding: EdgeInsets.only(left: 16.0, top: 20, bottom: 8),
            child: Text(
              "MORE FROM PLAYNIYA",
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  // Updated drawerTile to support onTap
  Widget _drawerTile(IconData icon, String title, {VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF418996),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ListTile(
          leading: Icon(icon, color: Colors.white),
          title: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
          onTap: onTap,
        ),
      ),
    );
  }

  Widget _drawerGroup(List<Widget> tiles) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF418996),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(children: tiles),
      ),
    );
  }
}
