
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:playniya_app/routes/route_names.dart';

// CORE & AUTH
import '../core/features/auth/presentation/cubit/splash_cubit.dart';
import '../core/features/auth/presentation/otp/screens/otp_verification_screen.dart';
import '../core/features/auth/presentation/pages/email_auth.dart';
import '../core/features/auth/presentation/pages/google_auth.dart';
import '../core/features/auth/presentation/pages/help_page.dart';
import '../core/features/auth/presentation/pages/login_screen.dart';
import '../core/features/auth/presentation/pages/true_caller_login.dart';
import '../core/features/splash/presentation/pages/language_selection_screen.dart';
import '../core/features/splash/presentation/pages/splash_screen.dart';
import '../core/screens/Carousel/carousel_screen.dart';
import '../dependencies/service_locator.dart';



// PRESENTATION (Main App UI)
import '../gamings/gaming/block_puzzle_game/splash/matchmaking_screen.dart';
import '../gamings/gaming/data/service/ludo_web_socket_service.dart';
import '../gamings/gaming/ludo/ludo_home_screen.dart';
import '../gamings/gaming/ludo/ludo_mach_macking/four_players.dart';
import '../gamings/gaming/ludo/ludo_mach_macking/three_players.dart';
import '../gamings/gaming/ludo/ludo_mach_macking/two_players.dart';
import '../gamings/gaming/presentation/screens/GamingChallengesScreen.dart';
import '../gamings/gaming/presentation/screens/fantasy_league_screen.dart';
import '../gamings/gaming/presentation/screens/games_list_screens/games_list_screen.dart';
import '../gamings/gaming/presentation/screens/opinion_gaming_screen.dart';
import '../presentation/add_cash.dart';
import '../presentation/app_home_screen.dart';
import '../presentation/how_it_works.dart';
import '../presentation/kyc/kyc_screen.dart';
import '../presentation/noticiations_screen.dart';
import '../presentation/payment_page.dart';
import '../presentation/wallets_page.dart';
import '../presentation/withdraw_screen.dart';
import '../presentation/withdrawal_successful_screen.dart';

// SHARED
import '../shared/screens/profile_view.dart';
import '../shared/screens/summary_screen.dart'; // Check if MatchResultScreen or WinnerScreen is meant here
import '../shared/screens/transaction.dart'; // TransactionDetailPage
// import '../shared/screens/upadets.dart'; // UpdateScreen if this is it
import '../shared/widgets/transaction_history.dart'; // TransactionHistoryPage

// Placeholder for screens you might be using for Tetris
class MatchMakingScreen extends StatelessWidget {
  // Placeholder for Tetris MatchMaking
  const MatchMakingScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("Tetris MatchMaking Placeholder")),
    body: Center(child: Text("Tetris MatchMaking")),
  );
}

class GameScreen extends StatelessWidget {
  // Placeholder for Tetris GameScreen
  const GameScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("Tetris Game Placeholder")),
    body: Center(child: Text("Tetris Game")),
  );
}

class IPhone9Screen extends StatelessWidget {
  // Placeholder
  const IPhone9Screen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("iPhone 9 Placeholder")),
    body: Center(child: Text("iPhone 9 Screen")),
  );
}

class PoorNetworkScreen extends StatelessWidget {
  // Placeholder
  const PoorNetworkScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("Poor Network Placeholder")),
    body: Center(child: Text("Poor Network")),
  );
}

class ReconnectionScreen extends StatelessWidget {
  // Placeholder
  const ReconnectionScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("Reconnection Placeholder")),
    body: Center(child: Text("Reconnection")),
  );
}

class WinnerScreen extends StatelessWidget {
  // General Winner Screen
  final int points;
  const WinnerScreen({Key? key, required this.points}) : super(key: key);
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("Winner Placeholder")),
    body: Center(child: Text("Winner! Points: $points")),
  );
}

class MatchResultScreen extends StatelessWidget {
  // General Match Result
  final int points;
  const MatchResultScreen({Key? key, required this.points}) : super(key: key);
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("Match Result Placeholder")),
    body: Center(child: Text("Match Result! Points: $points")),
  );
}

class CarromApp extends StatelessWidget {
  // Placeholder for Carrom
  const CarromApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("Carrom App Placeholder")),
    body: Center(child: Text("Carrom Game")),
  );
}

class AppRoutes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final args = settings.arguments as Map<String, dynamic>?;

    switch (settings.name) {
    // Splash and auth-related
      case RouteNames.splash:
        return MaterialPageRoute(
          builder:
              (_) => BlocProvider(
            create: (_) => getIt<SplashCubit>(),
            child: const SplashScreen(),
          ),
        );
      case RouteNames.language:
        return MaterialPageRoute(builder: (_) => LanguageSelectionScreen());
      case RouteNames.carousel:
        return MaterialPageRoute(builder: (_) => CarouselScreen());
      case RouteNames.login:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case RouteNames.otp:
        return MaterialPageRoute(builder: (_) => const OTPVerificationScreen());
      case RouteNames.emailauth:
        return MaterialPageRoute(builder: (_) => const ContinueWithEmailPage());
      case RouteNames.truecallerauth:
        return MaterialPageRoute(builder: (_) => const TrueCallerLoginPage());
      case RouteNames.googleauth:
        return MaterialPageRoute(builder: (_) => const GoogleLoginPage());
      case RouteNames.help:
        return MaterialPageRoute(builder: (_) => const HelpPage());

    // App Home and Profile
      case RouteNames.homepage:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case RouteNames.ProfilePage:
        return MaterialPageRoute(
          builder: (_) => ProfilePage(),
        ); // Assuming ProfilePage() is your class
      case RouteNames.ProfileScreenview:
        return MaterialPageRoute(
          builder: (_) => ProfileScreenview(),
        ); // Assuming ProfileScreenview()

    // KYC & Wallets
      case RouteNames.kycPage:
        return MaterialPageRoute(builder: (_) => KYCVerificationScreen());
      case RouteNames.WalletScreens:
        return MaterialPageRoute(builder: (_) => const WalletScreens());
      case RouteNames.WithdrawScreen:
        return MaterialPageRoute(builder: (_) => const WithdrawScreen());
      case RouteNames.WithdrawalSuccessfulScreen:
        return MaterialPageRoute(builder: (_) => WithdrawalSuccessfulScreen());
      case RouteNames.addPayment: // Unified add cash/payment route
        return MaterialPageRoute(builder: (_) => AddCashScreen());
      case RouteNames.PaymentOptionsScreen:
        return MaterialPageRoute(builder: (_) => PaymentOptionsScreen());

    // Other Screens
      case RouteNames.HowItWorksScreen:
        return MaterialPageRoute(builder: (_) => HowItWorksScreen());
      case RouteNames.NotificationScreen:
        return MaterialPageRoute(builder: (_) => NotificationScreen());

    // Gaming Routes
      case RouteNames.gamingOptions: // Fallthrough to gamingChallenges
      case RouteNames.gamingChallenges:
        return MaterialPageRoute(builder: (_) => GamingChallengesScreen());
      case RouteNames.opinionBased:
        return MaterialPageRoute(builder: (_) => const OpinionGamingScreen());
      case RouteNames.fantasySports:
        return MaterialPageRoute(builder: (_) => const FantasyLeagueScreen());

    // Games List (Main entry for selecting games)
      case RouteNames.gamesList: // Corrected to use the class name
        return MaterialPageRoute(builder: (_) => GamesListScreen());

    // Ludo Matchmaking & Game Screen
      case RouteNames.twoplayersscreen:
        if (args != null && args['webSocketService'] is WebSocketService) {
          return MaterialPageRoute(
            builder:
                (_) => TwoPlayersMatchMakingScreen(
              matchOptionId: args['matchOptionId'] as String,
              bettingAmount: args['bettingAmount'] as num,
              winningAmount: args['winningAmount'] as num,
             numberOfPlayers: args['numberOfPlayers'] as int,
              userName: args['userName'] as String,
              userUniqueId: args['userUniqueId'] as String,
              webSocketService:
              args['webSocketService'] as WebSocketService,
            ),
          );
        }
        return _errorRoute(settings.name);

      case RouteNames.threeplayersscreen:
        if (args != null && args['webSocketService'] is WebSocketService) {
          return MaterialPageRoute(
            builder: (_) => ThreePlayersMatchMakingScreen( // Ensure this class exists and takes same args
              matchOptionId: args['matchOptionId'] as String,
              bettingAmount: args['bettingAmount'] as num,
              winningAmount: args['winningAmount'] as num,
              numberOfPlayers: args['numberOfPlayers'] as int,
              userName: args['userName'] as String,
              userUniqueId: args['userUniqueId'] as String,
              webSocketService: args['webSocketService'] as WebSocketService,
            ),
          );
        }
        return _errorRoute(settings.name);

      case RouteNames.fourplayersscreen:
        if (args != null && args['webSocketService'] is WebSocketService) {
          return MaterialPageRoute(
            builder: (_) => FourPlayerMatchMakingScreen( // Ensure this class exists and takes same args
              matchOptionId: args['matchOptionId'] as String,
              bettingAmount: args['bettingAmount'] as num,
              winningAmount: args['winningAmount'] as num,
             numberOfPlayers: args['numberOfPlayers'] as int,
              userName: args['userName'] as String,
              userUniqueId: args['userUniqueId'] as String,
              webSocketService: args['webSocketService'] as WebSocketService,
            ),
          );
        }
        return _errorRoute(settings.name);

      case RouteNames.ludo_home:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => LudoHomeScreen(
            matchOptionId: args['matchOptionId'] ?? '',
            bettingAmount: args['bettingAmount'] ?? 0,
            winningAmount: args['winningAmount'] ?? 0,
            numberOfPlayers: args['numberOfPlayers'] ?? 2,
            userName: args['userName'] ?? '',
            userUniqueId: args['userUniqueId'] ?? '',
            webSocketService: args['webSocketService'],
            players: args['players'] ?? [],
            gameData: args['gameData'],
            currentRoomId: args['currentRoomId'] as String,
            mySessionId: args['mySessionId'] as String,
          ),
        );

      // case RouteNames.three_ludo_home:
    //   final args = settings.arguments as Map<String, dynamic>;
    //   return MaterialPageRoute(
    //     builder: (_) => LudoHomeScreen(
    //       matchOptionId: args['matchOptionId'] ?? '',
    //       bettingAmount: args['bettingAmount'] ?? 0,
    //       winningAmount: args['winningAmount'] ?? 0,
    //       numberOfPlayers: args['numberOfPlayers'] ?? 2,
    //       userName: args['userName'] ?? '',
    //       userUniqueId: args['userUniqueId'] ?? '',
    //       webSocketService: args['webSocketService'],
    //       players: args['players'] ?? [],
    //       gameData: args['gameData'],
    //       currentRoomId: args['currentRoomId'] as String,
    //       mySessionId: args['mySessionId'] as String,
    //     ),
    //   );

    // Tetris specific routes (using placeholders for now)
      case RouteNames.CarromStartingScreen:
        return MaterialPageRoute(builder: (_) => const CarromApp());
      case RouteNames.IPhone9Screen:
        return MaterialPageRoute(builder: (_) => const IPhone9Screen());
      case RouteNames.IPhone13Screen: // Tetris MatchMaking
        return MaterialPageRoute(builder: (_) => const MatchMakingScreen());
      case RouteNames.IPhone12Screen: // Tetris Game
        return MaterialPageRoute(builder: (_) => const GameScreen());
      case RouteNames.PoorNetworkScreen:
        return MaterialPageRoute(builder: (_) => const PoorNetworkScreen());
      case RouteNames.ReconnectionScreen:
        return MaterialPageRoute(builder: (_) => const ReconnectionScreen());
      case RouteNames.WinnerScreen: // General Winner Screen
        final points =
            args?['points'] as int? ?? 0; // Example: get points from args
        return MaterialPageRoute(builder: (_) => WinnerScreen(points: points));
      case RouteNames.MatchResultScreen: // General Match Result Screen
        final points =
            args?['points'] as int? ?? 0; // Example: get points from args
        return MaterialPageRoute(
          builder: (_) => MatchResultScreen(points: points),
        );

    // Transaction Routes
      case RouteNames.tranaction: // For TransactionHistoryPage
        return MaterialPageRoute(
          builder: (_) => TransactionHistoryPage(),
          settings: settings, // Pass settings if needed by the page
        );

      case RouteNames.TetrisblockPuzzlematchmakingScreen: // For TransactionHistoryPage
        return MaterialPageRoute(
          builder: (_) => TetrisblockPuzzlematchmakingScreen(),
          settings: settings, // Pass settings if needed by the page
        );


      case RouteNames.TransactionDetailPage:
        if (args != null && args['transaction'] is Map<String, dynamic>) {
          return MaterialPageRoute(
            builder:
                (_) => TransactionDetailPage(
              transaction: args['transaction'] as Map<String, dynamic>,
            ),
          );
        }
        return _errorRoute(
          settings.name,
          "Transaction data missing or invalid",
        );

      default:
        return _errorRoute(settings.name);
    }
  }

  static Route<dynamic> _errorRoute(
      String? routeName, [
        String message = 'Route not found or arguments missing!',
      ]) {
    return MaterialPageRoute(
      builder: (_) {
        return Scaffold(
          appBar: AppBar(title: const Text('Routing Error')),
          body: Center(
            child: Text('$message (Route: ${routeName ?? 'Unknown'})'),
          ),
        );
      },
    );
  }
}
