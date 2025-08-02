import 'dart:io'; // For SocketException
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_windowmanager_plus/flutter_windowmanager_plus.dart';
import 'package:playniya_app/gamings/gaming/presentation/widgets/shimmer_card.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import '../../../../../../core/constants/api_constants.dart';
import '../../../../../../core/services/model/wallet.dart';
import '../../../../../../core/services/wallet_service.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../../../../../../core/theme/backgroundEffectImage.dart';
import '../../../../../../routes/route_names.dart';

// Import added from the first file
import '../../../data/service/models/game_home_screen_model.dart';
import '../../../data/service/ludo_web_socket_service.dart';
import '../../../data/service/models/match_options_model.dart';
import '../../widgets/game_header.dart';
import '../../widgets/game_info_buttons.dart';
import '../../widgets/game_type_tabs.dart';
import '../../widgets/match_option_card.dart';
import '../filter_screen.dart';

class GamesListScreen extends StatefulWidget {
  @override
  _GamesListScreenState createState() => _GamesListScreenState();
}

class _GamesListScreenState extends State<GamesListScreen>
    with TickerProviderStateMixin {
  int selectedIndex = 0;
  String? gameName;
  String? gameImage;
  List<ListElement> _allMatchOptions = [];
  List<ListElement> _filteredMatchOptions = [];
  bool isLoading = true;
  late AnimationController _shimmerController;
  bool _isCheckingBalance = false;

  final WebSocketService _webSocketService = WebSocketService();

  @override
  void initState() {
    super.initState();
    _secureScreen();
    _loadGameDetails();
    _initializeShimmerAnimation();
    _fetchMatchOptions();
  }

  // Method added from the first file
  Future<void> handleGameTap(BuildContext context, AllGame game) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedGameId', game.id);
    await prefs.setString('selectedGameName', game.name);
    await prefs.setString('selectedGameImage', game.bgImage);
    await prefs.setString('selectedGameCategory', game.category.join(','));
    print("😂😂😂😂😂😂");
    print(handleGameTap);
  }

  void _initializeShimmerAnimation() {
    _shimmerController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    _webSocketService.dispose();
    super.dispose();
  }

  Future<void> _secureScreen() async {
    try {
      await FlutterWindowManagerPlus.addFlags(
        FlutterWindowManagerPlus.FLAG_SECURE,
      );
      await FlutterWindowManagerPlus.addFlags(
        FlutterWindowManagerPlus.FLAG_KEEP_SCREEN_ON,
      );
    } catch (e) {
      print("Error securing screen: $e");
    }
  }

  Future<void> _loadGameDetails() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() {
        gameName = prefs.getString('selectedGameName') ?? "Game".tr();
        gameImage = prefs.getString('selectedGameImage') ?? "";
      });
    }
  }

  Future<http.Response?> _makeAuthenticatedRequest(String url) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final accessToken = prefs.getString('accessToken');

      if (accessToken == null) {
        print('Authentication Error: No access token found.');
        if (mounted) _handleTokenExpiry();
        return null;
      }

      print('--- Attempting API Request ---');
      print('URL: $url');

      Uri parsedUri;
      try {
        parsedUri = Uri.parse(url);
      } catch (e) {
        print('URL Parsing Error: The URL string "$url" is malformed. Error: $e');
        return null;
      }

      final response = await http.get(
        parsedUri,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
      ).timeout(
        Duration(seconds: 20),
        onTimeout: () {
          print('API Request Timeout: The request to $url timed out after 20 seconds.');
          return http.Response('Error: Request Timeout', 408);
        },
      );

      print('--- API Response Received (URL: $url) ---');
      print('Status Code: ${response.statusCode}');
      return response;
    } on SocketException catch (e) {
      print('Network Error (SocketException) for $url: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Network error. Please check connection.'.tr()))
        );
      }
      return null;
    } on http.ClientException catch (e) {
      print('HTTP Client Error (ClientException) for $url: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Could not connect to server.'.tr()))
        );
      }
      return null;
    } catch (e, s) {
      print('Unexpected Error making authenticated request to $url: $e');
      print('Stack trace: $s');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('An unexpected error occurred.'.tr()))
        );
      }
      return null;
    }
  }

  Future<void> _fetchMatchOptions() async {
    if (mounted) setState(() => isLoading = true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final gameId = prefs.getString('selectedGameId');

      if (gameId == null) {
        print('GameId is null - check if selectedGameId is properly saved');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Game not selected. Please go back and select a game.'.tr()))
          );
          setState(() => isLoading = false);
        }
        return;
      }

      final url = ApiConstants.getMatchOptions(gameId);
      final response = await _makeAuthenticatedRequest(url);

      if (!mounted) return;

      if (response == null) {
        setState(() => isLoading = false);
        return;
      }

      if (response.statusCode == 200) {
        final matchOptionsData = matchOptionsFromJson(response.body);
        setState(() {
          _allMatchOptions = matchOptionsData.list;
          _applyFilters();
          isLoading = false;
        });
      } else if (response.statusCode == 401) {
        print('Token expired or invalid for match options');
        _handleTokenExpiry();
        setState(() => isLoading = false);
      } else {
        print('Failed to load match options. Status code: ${response.statusCode}');
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to load matches: ${response.reasonPhrase ?? ""}'.tr()))
        );
        setState(() => isLoading = false);
      }
    } catch (e) {
      print('Error fetching match options: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error loading matches. Please try again.'.tr()))
        );
        setState(() => isLoading = false);
      }
    }
  }

  void _applyFilters() {
    _filteredMatchOptions = List.from(_allMatchOptions);
    if (mounted) setState(() {});
  }

  void _handleTokenExpiry() {
    if (!mounted) return;
    if (ModalRoute.of(context)?.isCurrent == true) {
      _showTokenExpiryDialog();
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && ModalRoute.of(context)?.isCurrent == true) {
          _showTokenExpiryDialog();
        }
      });
    }
  }

  void _showTokenExpiryDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: Text('Session Expired'.tr()),
        content: Text('Please login again to continue.'.tr()),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              Navigator.pushNamedAndRemoveUntil(context, RouteNames.login, (route) => false);
            },
            child: Text('OK'.tr()),
          ),
        ],
      ),
    );
  }

  // Merged and corrected method from both files
  String? _getRouteNameForGame(String? gameName, int numberOfPlayers) {
    if (gameName == null) return null;

    String gameNameLower = gameName;

    switch (gameNameLower) {
      case 'Ludo':
      // This logic is from the second file (it was commented out in the first)
        switch (numberOfPlayers) {
          case 2:
            return RouteNames.twoplayersscreen;
          case 3:
            return RouteNames.threeplayersscreen;
          case 4:
            return RouteNames.fourplayersscreen;
          default:
            return null;
        }

      case 'Tetris(block Puzzle)':
        print("🟡🟡🟡inside block puzzle");
        switch (numberOfPlayers) {
          case 2:
            print("💕💕💕💕💕💕");
            return RouteNames.TetrisblockPuzzlematchmakingScreen;
          case 3:
            return null;
          case 4:
            return null;
          default:
            return null;
        }

      case 'Carrom':
        switch (numberOfPlayers) {
          case 2:
            return null;
          case 4:
            return null;
          default:
            return null;
        }

      case 'Basketball':
        switch (numberOfPlayers) {
          case 2:
            return null;
          default:
            return null;
        }

      case 'Archery2':
        switch (numberOfPlayers) {
          case 2:
            return null;
          case 3:
            return null;
          case 4:
            return null;
          default:
            return null;
        }

      case 'tic tac toe':
        switch (numberOfPlayers) {
          case 2:
            return null;
          case 3:
            return null;
          case 4:
            return null;
          default:
            return null;
        }
      default:
        return null;
    }
  }

  void _showUnsupportedGameDialog(String? gameName, int numberOfPlayers) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Game Not Available'.tr()),
        content: Text(
            gameName != null
                ? '$gameName with $numberOfPlayers players is not available yet. Coming soon!'.tr()
                : 'This game mode is not available yet. Coming soon!'.tr()
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text('OK'.tr()),
          ),
        ],
      ),
    );
  }

  // Method added from the first file
  Future<void> _storeMatchOptionData(ListElement matchOption, String effectiveUserName, String userUniqueId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('currentMatchOptionId', matchOption.id);
      await prefs.setInt('currentBettingAmount', matchOption.bettingAmount);
      await prefs.setInt('currentWinningAmount', matchOption.winningAmount);
      await prefs.setInt('currentNumberOfPlayers', matchOption.numberOfPlayers);
      await prefs.setInt('currentMinimumPlayers', matchOption.minimumPlayers);
      await prefs.setString('currentMatchType', matchOption.type);
      await prefs.setString('currentGameId', matchOption.gameId);
      await prefs.setInt('currentActiveRoomCount', matchOption.activeRoomCount);
      await prefs.setString('currentUserName', effectiveUserName);
      await prefs.setString('currentUserUniqueId', userUniqueId);
      await prefs.setBool('currentUseBonus', true);
      await prefs.setString('currentGameName', gameName ?? '');
    } catch (e) {
      print("❌ Error storing match option data: $e");
    }
  }

  // Fully merged and corrected navigation logic
  Future<void> _navigateToMatchMaking(ListElement matchOption) async {
    if (_isCheckingBalance) return;

    if (mounted) setState(() => _isCheckingBalance = true);

    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Checking balance...'.tr(), style: TextStyle(color: Colors.white)), backgroundColor: AppColors.buttonColor)
    );

    try {
      final WalletModels? walletData = await WalletService.fetchWallet();

      if (!mounted) {
        setState(() => _isCheckingBalance = false);
        return;
      }
      ScaffoldMessenger.of(context).hideCurrentSnackBar();

      if (walletData == null || walletData.data == null) {
        print("Error fetching wallet balance or wallet data is null.");
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Could not check balance. Please try again.".tr()))
        );
        if (mounted) setState(() => _isCheckingBalance = false);
        return;
      }

      final totalBalance = (walletData.data.depositedAmount) +
          (walletData.data.initialbonusAmount) +
          (walletData.data.withdrawAmount);

      print("Match Betting Amount: ${matchOption.bettingAmount}");
      print("User Total Balance: $totalBalance");

      if (totalBalance >= matchOption.bettingAmount) {
        final prefs = await SharedPreferences.getInstance();
        final String? userName = prefs.getString('name');
        final String? userUniqueId = prefs.getString('uniqueId');

        if (userUniqueId == null || userUniqueId.isEmpty) {
          debugPrint("❌ ERROR: User's unique ID not found. Matchmaking cancelled.");
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("User ID not found. Please re-login.".tr()))
            );
          }
          if (mounted) setState(() => _isCheckingBalance = false);
          return;
        }

        final String effectiveUserName = (userName == null || userName.isEmpty)
            ? "Player" // Standardized default name
            : userName;

        debugPrint("======================================================");
        debugPrint("🔍 DEBUGGING: Pre-WebSocket Join Data Check:");
        debugPrint("   - Effective Name to be used: '$effectiveUserName'");
        debugPrint("   - Unique ID from SharedPreferences: '$userUniqueId'");
        debugPrint("   - Game Name: '$gameName'");
        debugPrint("   - Number of Players: '${matchOption.numberOfPlayers}'");
        debugPrint("======================================================");

        // Step 1: Store match data (from file 1)
        await _storeMatchOptionData(matchOption, effectiveUserName, userUniqueId);

        // Step 2: Get the route name
        String? routeName = _getRouteNameForGame(gameName, matchOption.numberOfPlayers);

        if (routeName == null) {
          _showUnsupportedGameDialog(gameName, matchOption.numberOfPlayers);
          setState(() => _isCheckingBalance = false);
          return;
        }

        // Step 3: Connect to WebSocket and join match (from file 2)
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Connecting to server...'.tr(), style: TextStyle(color: Colors.white)), backgroundColor: AppColors.brown)
          );
        }

        bool wsConnected = await _webSocketService.connect();
        if (!mounted) {
          setState(() => _isCheckingBalance = false);
          return;
        }
        ScaffoldMessenger.of(context).hideCurrentSnackBar();

        if (!wsConnected) {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Could not connect to matchmaking server. Please try again.".tr()))
          );
          setState(() => _isCheckingBalance = false);
          return;
        }

        _webSocketService.joinMatch(
          matchOptionId: matchOption.id,
          userId: userUniqueId,
          userName: effectiveUserName,
          bettingAmount: matchOption.bettingAmount.toDouble(),
          numberOfPlayers: matchOption.numberOfPlayers,
        );

        // Step 4: Navigate to the matchmaking screen
        if (mounted) {
          Navigator.pushNamed(
            context,
            routeName,
            arguments: {
              'matchOptionId': matchOption.id,
              'bettingAmount': matchOption.bettingAmount,
              'winningAmount': matchOption.winningAmount,
              'numberOfPlayers': matchOption.numberOfPlayers,
              'userName': effectiveUserName,
              'userUniqueId': userUniqueId,
              'webSocketService': _webSocketService,
              'useBonus': true,
              'gameName': gameName,
            },
          );
        }
      } else {
        print("Insufficient balance. Wallet: $totalBalance, Required: ${matchOption.bettingAmount}. Navigating to add cash screen.");
        if (mounted) {
          Navigator.pushNamed(context, RouteNames.addPayment);
        }
      }
    } catch (e, s) {
      print("Error during navigateToMatchMaking (balance check or navigation): $e");
      print(s);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("An error occurred. Please try again.".tr()))
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isCheckingBalance = false;
        });
      }
    }
  }

  void _showFilterScreen() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (modalContext) {
        return DraggableScrollableSheet(
          maxChildSize: 0.95,
          minChildSize: 0.3,
          initialChildSize: 0.6,
          expand: false,
          snap: true,
          builder: (bsContext, scrollController) {
            return Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomLeft,
                  end: Alignment.topLeft,
                  colors: [Color(0xFF1D2939), AppColors.buttonColor],
                ),
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                children: [
                  SizedBox(height: 12),
                  Container(
                    width: 60,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  SizedBox(height: 12),
                  Expanded(
                    child: FilterScreen(
                      scrollController: scrollController,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    ).then((filterResult) {
      if (filterResult != null) {
        print("Filter result received: $filterResult");
      }
    });
  }

  void _onTabSelected(int index) {
    if (mounted) {
      setState(() {
        selectedIndex = index;
        _applyFilters();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.buttonColor, AppColors.background],
              ),
            ),
            child: SafeArea(
              child: RefreshIndicator(
                onRefresh: _fetchMatchOptions,
                color: AppColors.whiteColor,
                child: SingleChildScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  child: Stack(
                    children: [
                      BackgroundEffectImages(),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 80.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GameHeader(
                              gameName: gameName,
                              gameImage: gameImage,
                              onBackPress: () => Navigator.pop(context),
                            ),
                            SizedBox(height: 20),
                            GameInfoButtons(),
                            SizedBox(height: 30),
                            GameTypeTabs(
                              selectedIndex: selectedIndex,
                              onTabSelected: _onTabSelected,
                            ),
                            SizedBox(height: 25),
                            _buildMatchOptionsList(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 20,
          right: 20,
          child: FloatingActionButton(
            onPressed: _showFilterScreen,
            child: Icon(Icons.filter_list),
          ),
        ),
      ],
    );
  }

  Widget _buildMatchOptionsList() {
    if (isLoading) {
      return Column(
        children: List.generate(
          3,
              (index) => ShimmerCard(shimmerController: _shimmerController),
        ),
      );
    } else if (_filteredMatchOptions.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 50.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _allMatchOptions.isEmpty
                    ? "No matches available for this game yet.".tr()
                    : "No matches found for the current filters/category.".tr(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.whiteColor.withOpacity(0.8),
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      return ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: _filteredMatchOptions.length,
        itemBuilder: (context, index) => MatchOptionCard(
          matchOption: _filteredMatchOptions[index],
          onPlay: _isCheckingBalance ? (_) {} : _navigateToMatchMaking,
        ),
      );
    }
  }
}