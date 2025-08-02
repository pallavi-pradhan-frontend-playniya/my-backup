import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:playniya_app/shared/screens/profile_view.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/theme/app_colors.dart';
import '../../routes/route_names.dart';



class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
   bool isLoading = true;
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // App Bar
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                        size: 24,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    isLoading
                        ? shimmerBox(width: 100, height: 20)
                        : const Text(
                      'summary',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ).tr(),
                  ],
                ),
              ),

              // Profile Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: isLoading
                    ? shimmerBox(height: 160)
                    : ProfileCard(),
              ),

              // Badges Section
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: isLoading
                    ? shimmerBox(height: 90)
                    : buildBadgeSection(),
              ),

              // Games Section
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: isLoading
                    ? shimmerBox(height: 180)
                    : buildGamesSection(),
              ),

              // Fantasy Section 1
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: isLoading
                    ? shimmerBox(height: 180)
                    : buildFantasySection(),
              ),

              // Fantasy Section 2
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: isLoading
                    ? shimmerBox(height: 180)
                    : buildFantasySection(),

              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget shimmerBox({double width = double.infinity, double height = 100}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade800,
      highlightColor: Colors.grey.shade700,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.grey.shade800,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget ProfileCard() => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: const Color(0xFF2A3142),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      children: [
        Row(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Colors.red, Color(0xFF5A1515)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(color: Colors.white, width: 1),
              ),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Travis Head',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'UserId: RQ45Best',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, RouteNames.ProfileScreenview);
                    },

                    child: Text(
                      "view_edit_profile".tr(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Row(
                    children: [
                      Column(
                        children: [
                          Container(
                            width: 24,
                            height: 24,
                            decoration: const BoxDecoration(
                              color: Colors.amber,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.star,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'mythical'.tr(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_right_alt,
                          color: Colors.white),
                      const SizedBox(width: 8),
                      Column(
                        children: [
                          Container(
                            width: 24,
                            height: 24,
                            decoration: const BoxDecoration(
                              color: Colors.amber,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.emoji_events,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'legends'.tr(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    'rewards >'.tr(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: Colors.white, width: 1),
                ),
                child: LinearProgressIndicator(
                  value: 0.6,
                  backgroundColor: Colors.white.withOpacity(0.1),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Color.fromRGBO(65, 137, 150, 0.9),
                  ),
                  minHeight: 8,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'trade_more'.tr(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                  const Text(
                    '300/500',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget buildBadgeSection() => Container(
    decoration: BoxDecoration(
      color: const Color(0xFF2A3142),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      children: [
        SectionHeader(title: 'badges'.tr(), hasViewAll: true),
        SizedBox(
          height: 60,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: 6,
            itemBuilder: (context, index) {
              return Container(
                width: 50,
                height: 50,
                margin: const EdgeInsets.only(right: 12),
                decoration: const BoxDecoration(
                  color: Color(0xFF5BCFC5),
                  shape: BoxShape.circle,
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
      ],
    ),
  );

  Widget buildGamesSection() => Container(
    decoration: BoxDecoration(
      color: const Color(0xFF2A3142),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      children: [
        SectionHeader(title: 'games'.tr(), hasViewAll: false),
        const SizedBox(height: 8),
        buildGamesList(),
        SectionHeader(title: 'top_games'.tr(), hasViewAll: true),
        const SizedBox(height: 8),
        buildGamesList(),
        const SizedBox(height: 20),
      ],
    ),
  );

  Widget buildFantasySection() => Container(
    decoration: BoxDecoration(
      color: const Color(0xFF2A3142),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      children: [
        SectionHeader(title: 'fantasy'.tr(), hasViewAll: false),
        const SizedBox(height: 8),
        buildGamesList(),
        SectionHeader(title: 'top_matches'.tr(), hasViewAll: true),
        const SizedBox(height: 8),
        buildGamesList(),
        const SizedBox(height: 20),
      ],
    ),
  );

  Widget buildGamesList() {
    return SizedBox(
      height: 30,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 3,
        itemBuilder: (context, index) {
          return Container(
            width: 100,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF5BCFC5),
              borderRadius: BorderRadius.circular(3),
            ),
          );
        },
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final bool hasViewAll;

  const SectionHeader({Key? key, required this.title, required this.hasViewAll}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (hasViewAll)
            Text(
              'see_all >'.tr(),
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 14,
              ),
            ),
        ],
      ),
    );
  }
}
