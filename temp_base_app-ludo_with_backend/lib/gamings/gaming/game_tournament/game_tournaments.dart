// // import 'package:flutter/cupertino.dart';
// // import 'package:carousel_slider/carousel_slider.dart';
// // import 'package:flutter/material.dart';
// // import 'package:shimmer/shimmer.dart';
// //
// // import '../gamings/gaming/data/service/home_data_service.dart';
// // import '../gamings/gaming/data/service/models/game_home_screen_model.dart';
// //
// //
// //
// // class TournamentsSpecialSlider extends StatefulWidget {
// //   const TournamentsSpecialSlider({super.key});
// //
// //   @override
// //   State<TournamentsSpecialSlider> createState() => _TournamentsSpecialSliderState();
// // }
// //
// // class _TournamentsSpecialSliderState extends State<TournamentsSpecialSlider> {
// //   List<TodaySpecial> todaySpecials = [];
// //   bool isLoading = true;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     loadTodaySpecials();
// //   }
// //
// //   Future<void> loadTodaySpecials() async {
// //     try {
// //       final homeData = await HomeDataService().fetchHomeData();
// //       if (mounted) {
// //         setState(() {
// //           todaySpecials = homeData?.data.todaySpecials ?? [];
// //         });
// //       }
// //     } finally {
// //       if (mounted) setState(() => isLoading = false);
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return isLoading ? _buildShimmer() : _buildSlider();
// //   }
// //
// //   Widget _buildShimmer() {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 16.0),
// //       child: SizedBox(
// //         height: 100,
// //         child: Shimmer.fromColors(
// //           baseColor: Colors.grey.shade800,
// //           highlightColor: Colors.grey.shade600,
// //           child: ListView.builder(
// //             scrollDirection: Axis.horizontal,
// //             itemCount: 3,
// //             itemBuilder: (_, __) => Container(
// //               width: MediaQuery.of(context).size.width * 0.8,
// //               margin: const EdgeInsets.symmetric(horizontal: 10),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildSlider() {
// //     return CarouselSlider(
// //       options: CarouselOptions(
// //         height: 100,
// //         autoPlay: true,
// //         enlargeCenterPage: true,
// //         viewportFraction: 0.95,
// //       ),
// //       items: todaySpecials.map((item) {
// //         return Builder(
// //           builder: (context) => Container(
// //             margin: const EdgeInsets.symmetric(horizontal: 1),
// //             decoration: BoxDecoration(
// //               image: DecorationImage(
// //                 image: NetworkImage(item.bgImage),
// //                 fit: BoxFit.cover,
// //               ),
// //               borderRadius: BorderRadius.circular(1),
// //             ),
// //           ),
// //         );
// //       }).toList(),
// //     );
// //   }
// // }
// import 'package:flutter/cupertino.dart';
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart';
// import 'package:shimmer/shimmer.dart';
//
// import '../gamings/gaming/data/service/home_data_service.dart';
// import '../gamings/gaming/data/service/models/game_home_screen_model.dart';
//
// class TournamentsSpecialSlider extends StatefulWidget {
//   const TournamentsSpecialSlider({super.key});
//
//   @override
//   State<TournamentsSpecialSlider> createState() => _TournamentsSpecialSliderState();
// }
//
// class _TournamentsSpecialSliderState extends State<TournamentsSpecialSlider> {
//   List<Tournament> tournaments = [];
//   bool isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     loadTournaments();
//   }
//
//   Future<void> loadTournaments() async {
//     try {
//       final homeData = await HomeDataService().fetchHomeData();
//       if (mounted) {
//         setState(() {
//           tournaments = homeData?.data.tournaments ?? [];
//         });
//       }
//     } finally {
//       if (mounted) setState(() => isLoading = false);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return isLoading ? _buildShimmer() : _buildSlider();
//   }
//
//   Widget _buildShimmer() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 16.0),
//       child: SizedBox(
//         height: 100,
//         child: Shimmer.fromColors(
//           baseColor: Colors.grey.shade800,
//           highlightColor: Colors.grey.shade600,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: 3,
//             itemBuilder: (_, __) => Container(
//               width: MediaQuery.of(context).size.width * 0.8,
//               margin: const EdgeInsets.symmetric(horizontal: 10),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSlider() {
//     return CarouselSlider(
//       options: CarouselOptions(
//         height: 169,
//         autoPlay: true,
//         enlargeCenterPage: true,
//         viewportFraction: 0.95,
//       ),
//       items: tournaments.map((item) {
//         return Builder(
//           builder: (context) => Container(
//             margin: const EdgeInsets.symmetric(horizontal: 1),
//             decoration: BoxDecoration(
//               image: DecorationImage(
//                 image: NetworkImage(item.bgImage),
//                 fit: BoxFit.cover,
//               ),
//               borderRadius: BorderRadius.circular(1),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }

import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:playniya_app/gamings/gaming/game_tournament/tournamentsScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';

import '../data/service/home_data_service.dart';
import '../data/service/models/game_home_screen_model.dart';

class TournamentsSpecialSlider extends StatefulWidget {
  const TournamentsSpecialSlider({super.key});

  @override
  State<TournamentsSpecialSlider> createState() => _TournamentsSpecialSliderState();
}

class _TournamentsSpecialSliderState extends State<TournamentsSpecialSlider> {
  List<Tournament> tournaments = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadTournaments();
  }

  Future<void> loadTournaments() async {
    try {
      final homeData = await HomeDataService().fetchHomeData();
      if (mounted) {
        setState(() {
          tournaments = homeData?.data.tournaments ?? [];
        });
      }
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return isLoading ? _buildShimmer() : _buildSlider();
  }

  Widget _buildShimmer() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: SizedBox(
        height: 100,
        child: Shimmer.fromColors(
          baseColor: Colors.grey.shade800,
          highlightColor: Colors.grey.shade600,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 3,
            itemBuilder: (_, __) => Container(
              width: MediaQuery.of(context).size.width * 0.8,
              margin: const EdgeInsets.symmetric(horizontal: 10),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSlider() {
    return CarouselSlider(
      options: CarouselOptions(
        height: 165,
        autoPlay: true,
        enlargeCenterPage: true,
        viewportFraction: 0.95,
      ),
      items: tournaments.map((item) {
        return Builder(
          builder: (context) => GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => TournamentsScreen(tournaments: tournaments),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 1),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(item.bgImage),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}






































// sharedprefs me store data

class SharedPrefsHelper {
  static const String _tournamentsKey = 'tournaments_data';

  // Store tournaments data
  static Future<bool> storeTournaments(List<Tournament> tournaments) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<Map<String, dynamic>> tournamentsJson = tournaments.map((tournament) => tournament.toJson()).toList();
      String tournamentsString = json.encode(tournamentsJson);
      return await prefs.setString(_tournamentsKey, tournamentsString);
    } catch (e) {
      print('Error storing tournaments: $e');
      return false;
    }
  }

  // Retrieve tournaments data
  static Future<List<Tournament>> getTournaments() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? tournamentsString = prefs.getString(_tournamentsKey);

      if (tournamentsString == null) {
        return [];
      }

      List<dynamic> tournamentsJson = json.decode(tournamentsString);
      return tournamentsJson.map((json) => Tournament.fromJson(json)).toList();
    } catch (e) {
      print('Error retrieving tournaments: $e');
      return [];
    }
  }

  // Clear tournaments data
  static Future<bool> clearTournaments() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.remove(_tournamentsKey);
    } catch (e) {
      print('Error clearing tournaments: $e');
      return false;
    }
  }

  // Print tournaments data for debugging
  static Future<void> printTournamentsData() async {
    try {
      List<Tournament> tournaments = await getTournaments();

      print('=== TOURNAMENTS DATA FROM SHARED PREFERENCES ===');
      for (int i = 0; i < tournaments.length; i++) {
        Tournament tournament = tournaments[i];
        print('Tournament ${i + 1}:');
        print('  ID: ${tournament.id}');
        print('  Title: ${tournament.title}');
        print('  PPR: ${tournament.ppr}');
        print('  First Prize: ₹${tournament.firstPrize}');
        print('  Second Prize: ₹${tournament.secondPrize}');
        print('  Third Prize: ₹${tournament.thirdPrize}');
        print('  Entry Fee: ₹${tournament.entryFee}');
        print('  Allowed Count: ${tournament.allowedCount}');
        print('  Current Count: ${tournament.currentCount}');
        print('  Status: ${tournament.status}');
        print('  Game Name: ${tournament.gameId.name}');
        print('  Game Categories: ${tournament.gameId.category}');
        print('  Background Image: ${tournament.bgImage}');
        print('  Created At: ${tournament.createdAt}');
        print('  Updated At: ${tournament.updatedAt}');
        print('  Is Deleted: ${tournament.isDeleted}');
        print('  ----------------------------------------');
      }
      print('=== END OF TOURNAMENTS DATA ===');

    } catch (e) {
      print('Error printing tournaments data: $e');
    }
  }
}