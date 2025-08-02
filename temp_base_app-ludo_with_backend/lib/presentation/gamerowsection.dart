import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:playniya_app/presentation/sectionheading.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';

import '../core/constants/api_constants.dart';
import '../gamings/gaming/data/service/models/game_home_screen_model.dart';
import '../routes/route_names.dart';

class HomeSectionWidget extends StatelessWidget {
  final String title;
  final List<AllGame> games;
  final double cardWidth;
  final double cardHeight;

  const HomeSectionWidget({
    super.key,
    required this.title,
    required this.games,
    this.cardWidth = 116,
    this.cardHeight = 87,
  });

  Future<void> _handleGameTap(BuildContext context, AllGame game) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedGameId', game.id);
    await prefs.setString('selectedGameName', game.name);
    await prefs.setString('selectedGameImage', game.bgImage);
    await prefs.setString('selectedGameCategory', game.category.join(','));

    Navigator.pushNamed(context, RouteNames.gamesList); // Update if you use another route

  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(title: title),
        SizedBox(
          height: cardHeight + 30,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: games.length,
            itemBuilder: (_, index) {
              final game = games[index];
              return GestureDetector(
                onTap: () => _handleGameTap(context, game),
                child: Container(
                  width: cardWidth,
                  margin: const EdgeInsets.only(right: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          game.bgImage,
                          width: cardWidth,
                          height: cardHeight,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: cardWidth,
                            height: cardHeight,
                            color: Colors.grey,
                            child: const Icon(Icons.broken_image),
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        game.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final Future<Gamehomescreen?> _homeDataFuture;

  @override
  void initState() {
    super.initState();
    _homeDataFuture = _fetchHomeData();
  }

  Future<Gamehomescreen?> _fetchHomeData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('accessToken');

      if (token == null) return null;

      final response = await http.get(
        Uri.parse(ApiConstants.getHomeData),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        print("object");
        print(response);
        return gamehomescreenFromJson(response.body);
      }
    } catch (e) {
      debugPrint("Fetch Error: $e");
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Gamehomescreen?>(
      future: _homeDataFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(2, (_) => _buildShimmerSection(context)),
          );
        } else if (snapshot.hasError || snapshot.data == null) {
          return const Center(child: Text("Failed to load home data"));
        }

        final allGames = snapshot.data!.data.allGames;
        final gameIndex = {for (final g in allGames) g.id: g};
        final homeSections = snapshot.data!.data.homeSections;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: homeSections.map((section) {
            final List<AllGame> sectionGames = section.games
                .map((id) => gameIndex[id] ?? AllGame(id: '', name: 'N/A', category: const [], bgImage: ''))
                .where((g) => g.id.isNotEmpty)
                .toList();

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: HomeSectionWidget(
                title: section.title,
                games: sectionGames,
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildShimmerSection(BuildContext context) {
    const cardWidth = 116.0;
    const cardHeight = 87.0;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            width: 150,
            height: 20,
            color: Colors.grey[700],
          ),
          SizedBox(
            height: cardHeight + 30,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 5,
              itemBuilder: (_, __) {
                return Shimmer.fromColors(
                  baseColor: Colors.grey.shade800,
                  highlightColor: Colors.grey.shade600,
                  child: Container(
                    width: cardWidth,
                    margin: const EdgeInsets.only(right: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: cardWidth,
                          height: cardHeight,
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Container(
                          width: cardWidth * 0.8,
                          height: 12,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
