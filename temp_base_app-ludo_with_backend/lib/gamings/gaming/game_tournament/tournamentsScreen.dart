import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../data/service/models/game_home_screen_model.dart';
import 'data/service/tournament_api_Service.dart';

class TournamentsScreen extends StatefulWidget {
  final List<Tournament> tournaments;

  const TournamentsScreen({super.key, required this.tournaments});

  @override
  State<TournamentsScreen> createState() => _TournamentsScreenState();
}

class _TournamentsScreenState extends State<TournamentsScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  // Loading state for registration
  bool _isRegistering = false;
  String? _registrationError;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _loadUniqueId();
    _storeTournamentsInPrefs();
  }

  // -------------------- TOURNAMENT REGISTRATION --------------------
  Future<void> _registerForTournament(Tournament tournament) async {
    setState(() {
      _isRegistering = true;
      _registrationError = null;
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      final uniqueId = prefs.getString('uniqueId');

      if (uniqueId == null || uniqueId.isEmpty) {
        throw Exception('Unique ID not found in SharedPreferences');
      }

      debugPrint('=== STARTING TOURNAMENT REGISTRATION ===');
      debugPrint('Tournament: ${tournament.title}');
      debugPrint('Unique ID: $uniqueId');

      // Call API service
      final response = await TournamentApiService.registerForTournament(
        uniqueId: uniqueId,
        tournament: tournament,
        useBonus: true,
      );

      // Show success message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response.message),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }

      debugPrint('Tournament registration successful: ${response.message}');

      // Optionally update tournament data or navigate
      // You might want to refresh the tournaments list here

    } catch (e) {
      debugPrint('Tournament registration error: $e');
      setState(() {
        _registrationError = e.toString();
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Registration failed: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      setState(() {
        _isRegistering = false;
      });
    }
  }

  // -------------------- INITIALISATION HELPERS --------------------
  void _initAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(begin: const Offset(0, .5), end: Offset.zero)
        .animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeOutBack),
    );

    _fadeController.forward();
    _slideController.forward();
  }

  // -------------------- READ uniqueId FROM PREFS --------------------
  Future<void> _loadUniqueId() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final uniqueId = prefs.getString('uniqueId');

      if (uniqueId != null && uniqueId.isNotEmpty) {
        debugPrint(
          '=== UNIQUE ID FROM SHARED PREFERENCES ===\n$uniqueId\n======================================',
        );
      } else {
        debugPrint('uniqueId SharedPreferences me nahi hai ');
      }
    } catch (e) {
      debugPrint('uniqueId $e');
    }
  }

  // -------------------- STORE TOURNAMENTS IN PREFS --------------------
  Future<void> _storeTournamentsInPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Convert tournaments to JSON string
      List<Map<String, dynamic>> tournamentsJson =
      widget.tournaments.map((t) => t.toJson()).toList();
      String tournamentsString = json.encode(tournamentsJson);

      // Store in SharedPreferences
      await prefs.setString('tournaments_data', tournamentsString);

      // Print in console
      debugPrint('=== TOURNAMENTS DATA STORED IN SHARED PREFERENCES ===');
      for (int i = 0; i < widget.tournaments.length; i++) {
        Tournament t = widget.tournaments[i];
        debugPrint('Tournament ${i + 1}:');
        debugPrint('  ID: ${t.id}');
        debugPrint('  Title: ${t.title}');
        debugPrint('  PPR: ${t.ppr}');
        debugPrint('  First Prize: ₹${t.firstPrize}');
        debugPrint('  Second Prize: ₹${t.secondPrize}');
        debugPrint('  Third Prize: ₹${t.thirdPrize}');
        debugPrint('  Entry Fee: ₹${t.entryFee}');
        debugPrint('  Allowed Count: ${t.allowedCount}');
        debugPrint('  Current Count: ${t.currentCount}');
        debugPrint('  Status: ${t.status}');
        debugPrint('  Game Name: ${t.gameId.name}');
        debugPrint('  Game Categories: ${t.gameId.category}');
        debugPrint('  Background Image: ${t.bgImage}');
        debugPrint('  Created At: ${t.createdAt}');
        debugPrint('  Updated At: ${t.updatedAt}');
        debugPrint('  Is Deleted: ${t.isDeleted}');
        debugPrint('  ----------------------------------------');
      }
      debugPrint('=== END OF TOURNAMENTS DATA ===');
    } catch (e) {
      debugPrint('Error storing tournaments data: $e');
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  // -------------------- UI --------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          widget.tournaments.isEmpty
              ? _buildEmptyState()
              : _buildTournamentsList(),
        ],
      ),
    );
  }

  // ---------- APP BAR ----------
  SliverAppBar _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 120,
      floating: false,
      pinned: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.3),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        title: ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Colors.orange, Colors.deepOrange],
          ).createShader(bounds),
          child: const Text(
            'Tournaments',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
        ),
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF1A1A1A),
                Color(0xFF0A0A0A),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------- EMPTY STATE ----------
  SliverFillRemaining _buildEmptyState() {
    return SliverFillRemaining(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.sports_esports_outlined,
                size: 80, color: Colors.grey[600]),
            const SizedBox(height: 16),
            Text(
              'No tournaments available',
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- TOURNAMENTS LIST ----------
  SliverPadding _buildTournamentsList() {
    return SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
              (context, index) {
            return FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 300 + (index * 100)),
                  curve: Curves.easeOutBack,
                  child: _buildTournamentCard(widget.tournaments[index], index),
                ),
              ),
            );
          },
          childCount: widget.tournaments.length,
        ),
      ),
    );
  }

  // ---------- CARD ----------
  Widget _buildTournamentCard(Tournament t, int index) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 600 + (index * 100)),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.easeOutBack,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Container(
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white38,
                  Colors.white54,

                ],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ----------- IMAGE + STATUS ----------
                  Stack(
                    children: [
                      Hero(
                        tag: 'tournament_${t.id}',
                        child: Container(
                          height: 180,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(t.bgImage),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.7),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 12,
                        right: 12,
                        child: _buildAnimatedStatusChip(t.status),
                      ),
                    ],
                  ),
                  // ----------- DETAILS -----------
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTitleRow(t),
                        const SizedBox(height: 20),
                        _buildPrizeRow(t),
                        const SizedBox(height: 16),
                        _buildInfoChipsRow(t),
                        const SizedBox(height: 12),
                        _buildAnimatedInfoChip('⚡ PPR', '${t.ppr}', Colors.purple),
                        const SizedBox(height: 20),
                        _buildJoinButton(t),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ---------- SUB‑WIDGETS ----------
  Widget _buildTitleRow(Tournament t) {
    return Row(
      children: [
        TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 800),
          tween: Tween(begin: 0.0, end: 1.0),
          curve: Curves.elasticOut,
          builder: (context, value, child) {
            return Transform.scale(
              scale: value,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    t.gameId.bgImage,
                    height: 60,
                    width: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        color: Colors.grey[800],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.games,
                          color: Colors.orange, size: 30),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [Colors.white, Colors.grey],
                ).createShader(bounds),
                child: Text(
                  t.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border:
                      Border.all(color: Colors.orange.withOpacity(0.3)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.games,
                            color: Colors.orange, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          t.gameId.name,
                          style: const TextStyle(
                            color: Colors.orange,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPrizeRow(Tournament t) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildAnimatedPrizeInfo('🥇 1st', t.firstPrize, Colors.yellow),
          _buildAnimatedPrizeInfo('🥈 2nd', t.secondPrize, Colors.grey[300]!),
          _buildAnimatedPrizeInfo('🥉 3rd', t.thirdPrize, Colors.orange),
        ],
      ),
    );
  }

  Widget _buildInfoChipsRow(Tournament t) {
    return Row(
      children: [
        Expanded(
          child: _buildAnimatedInfoChip(
              '💰 Entry Fee', '₹${t.entryFee}', Colors.green),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildAnimatedInfoChip('👥 Slots',
              '${t.currentCount}/${t.allowedCount}', Colors.blue),
        ),
      ],
    );
  }

  Widget _buildJoinButton(Tournament t) {
    final canJoin = t.status == 'announced' && t.currentCount < t.allowedCount;
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 600),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.easeOutBack,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Container(
            width: double.infinity,
            height: 56,
            decoration: BoxDecoration(
              gradient: canJoin
                  ? const LinearGradient(
                colors: [Colors.orange, Colors.deepOrange],
              )
                  : LinearGradient(
                colors: [Colors.grey[700]!, Colors.grey[600]!],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: canJoin && !_isRegistering
                    ? () {
                  _registerForTournament(t);
                }
                    : null,
                child: Center(
                  child: _isRegistering
                      ? const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  )
                      : Text(
                    t.currentCount >= t.allowedCount
                        ? '🔒 Tournament Full'
                        : t.status == 'announced'
                        ? '🚀 Join Tournament'
                        : '📋 Tournament ${t.status}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // ---------- REUSABLE CHIP / BADGES ----------
  Widget _buildAnimatedPrizeInfo(String label, int amount, Color color) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 800),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Column(
            children: [
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: color.withOpacity(0.3)),
                ),
                child: Text(
                  '₹$amount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAnimatedInfoChip(String label, String value, Color color) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 600),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.easeOutBack,
      builder: (context, v, child) {
        return Transform.scale(
          scale: v,
          child: Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: color.withOpacity(0.3)),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAnimatedStatusChip(String status) {
    Color statusColor;
    String statusEmoji;
    switch (status.toLowerCase()) {
      case 'announced':
        statusColor = Colors.green;
        statusEmoji = '🎯';
        break;
      case 'live':
        statusColor = Colors.red;
        statusEmoji = '🔴';
        break;
      case 'completed':
        statusColor = Colors.grey;
        statusEmoji = '✅';
        break;
      default:
        statusColor = Colors.orange;
        statusEmoji = '⏰';
    }

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 1000),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.elasticOut,
      builder: (context, v, child) {
        return Transform.scale(
          scale: v,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.9),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: statusColor.withOpacity(0.4),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(statusEmoji, style: const TextStyle(fontSize: 12)),
                const SizedBox(width: 4),
                Text(
                  status.toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}