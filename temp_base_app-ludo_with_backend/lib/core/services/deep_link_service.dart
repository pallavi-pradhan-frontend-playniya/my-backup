// import 'package:uni_links/uni_links.dart';
// import 'dart:async';
// import 'package:flutter/material.dart';
//
// import '../../routes/route_names.dart';
//
// class DeepLinkService {
//   StreamSubscription? _sub;
//   final GlobalKey<NavigatorState> navigatorKey;
//
//   DeepLinkService({required this.navigatorKey});
//
//   void init() async {
//     try {
//       final initialLink = await getInitialLink();
//       if (initialLink != null) {
//         _handleLink(initialLink);
//       }
//
//       _sub = linkStream.listen((String? link) {
//         if (link != null) {
//           _handleLink(link);
//         }
//       }, onError: (err) {
//         print('Deep link error: $err');
//       });
//     } catch (e) {
//       print('Deep link failed: $e');
//     }
//   }
//
//   void _handleLink(String url) {
//     final uri = Uri.parse(url);
//     final path = uri.path;
//
//     switch (path) {
//       case RouteNames.login:
//         navigatorKey.currentState?.pushNamed(RouteNames.login);
//         break;
//       case RouteNames.profileScreen:
//         navigatorKey.currentState?.pushNamed(
//           RouteNames.profileScreen,
//           arguments: uri.queryParameters,
//         );
//         break;
//       case RouteNames.homepage:
//         navigatorKey.currentState?.pushNamed(RouteNames.homepage);
//         break;
//       default:
//         print('Unhandled deep link: $path');
//     }
//   }
//
//   void dispose() {
//     _sub?.cancel();
//   }
// }
