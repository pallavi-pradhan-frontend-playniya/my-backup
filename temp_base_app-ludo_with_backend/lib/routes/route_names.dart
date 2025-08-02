
class RouteNames {
  static const String interestPage = "interest_page";
  static const String interestPage2 = "interest_screen2";
  static const String kycPage = "kyc_screen";

  ///tetris
  static const String IPhone9Screen = "iphone9_screen";
  static const String IPhone13Screen = "iphone13_screen"; // Used for MatchMakingScreen in your current AppRoutes
  static const String IPhone12Screen = "tetris_real_game_screen"; // Used for GameScreen (tetris)
  static const String WinnerScreen = "winner_screen";
  static const String MatchResultScreen = "iphone6_screen"; // Used for MatchResultScreen (tetris)
  static const String PoorNetworkScreen = "poor_network_screen";
  static const String ReconnectionScreen = "reconnection_screen";

  ///Carrom
  static const String CarromStartingScreen = "carrom_starting_screen.dart";
  static const String CarromPlayerMachingScreen = "player_matchting_screen.dartn";
  static const String CarromGameScreen = "carrom_game_screen.dart";
  static const String CarromLosserScreen = "carrom_losser_screen.dart";
  static const String CarromconnectionlostScreen = "networklost_screen.dart";

  // Core App Flow
  static const String splash = '/';
  static const String language = '/language';
  static const String carousel = '/carousel';
  static const String login = '/login';
  static const String otp = '/otp';
  static const String homepage = '/homepage';

  // Auth
  static const String emailauth = '/ContinueWithEmailPage';
  static const String truecallerauth = '/truecaller';
  static const String googleauth = '/google';
  static const String help = '/help';

  // Gaming General
  static const String gamingOptions = '/gaming-options';
  static const String gamingChallenges = '/gaming-challenges';
  static const String opinionBased = '/opinion-gaming';
  static const String fantasySports = '/fantasy-league';
  static const String gamesList = '/gamesList'; // Used for GamesListScreen

  // Ludo Matchmaking & Game
  static const String twoplayersscreen = '/twoplayersscreen';
  static const String threeplayersscreen = '/threeplayersscreen';
  static const String fourplayersscreen = '/fourplayersscreen';
  // Wallet & Payments
  static const String WalletScreens = '/WalletScreens';
  static const String addCash = '/addCash'; // Possibly same as addPayment, verify
  static const String addPayment = '/addPayment';
  static const String WithdrawScreen = '/WithdrawScreen';
  static const String WithdrawalSuccessfulScreen = '/WithdrawalSuccessfulScreen';
  static const String PaymentOptionsScreen = '/PaymentOptionsScreen';

  // Profile & Others
  static const String ProfilePage = '/ProfilePage';
  static const String ProfileScreenview = '/ProfileScreenview';
  static const String HowItWorksScreen = '/HowItWorksScreen';
  static const String NotificationScreen = '/NotificationScreen';
  static const String UpdateScreen = '/UpdateScreen'; // Check if used/defined

  // Transactions
  static const String tranaction = '/tranaction'; // For TransactionHistoryPage
  static const String TransactionDetailPage = '/TransactionDetailPage';

  // Unused or specific (verify usage)
  static const String chatScreen = '/chat';
  static const String winnersScreen = '/winners';
  static const String profileScreen = '/profile';
  static const String howToPlay = '/howToPlay';
  static const String responsiblePlay = '/responsiblePlay';
  static const String moreOptions = '/more';
  static const String supportScreen = '/support';
  static const String ludo_home = '/ludo_home';
  static const String three_ludo_home = '/three_ludo_home';
  static const String chessGame = '/chessGame';
  static const String carromGame = '/carromGame';
  static const String snakeAndLadder = '/snakeAndLadder';
  static const String poolGame = '/poolGame';
  static const String carromTwoPlayers = '/carromTwoPlayers';
  static const String carromFourPlayers = '/carromFourPlayers';
  static const String TetrisblockPuzzlematchmakingScreen = '/TetrisblockPuzzlematchmakingScreen';





  //static const String GamesListScreen = '/GamesListScreen'; // Alternative name for gamesList, ensure consistency
}