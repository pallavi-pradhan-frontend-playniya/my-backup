
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';

class AnimatedLeaderboardCard extends StatefulWidget {
  final int rank;
  final String playerName;
  final String score;
  final String? winAmount;
  final String imagePath;
  final bool isWinner;
  final int animationDelay;
  final bool isMainPlayer;

  const AnimatedLeaderboardCard({
    Key? key,
    required this.rank,
    required this.playerName,
    required this.score,
    this.winAmount,
    required this.imagePath,
    this.isWinner = false,
    this.animationDelay = 0,
    this.isMainPlayer = false,
  }) : super(key: key);

  @override
  State<AnimatedLeaderboardCard> createState() =>
      _AnimatedLeaderboardCardState();
}

class _AnimatedLeaderboardCardState extends State<AnimatedLeaderboardCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    Future.delayed(Duration(milliseconds: widget.animationDelay), () {
      if (mounted) {
        _animationController.forward();
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Widget _getRankIcon() {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        border: Border.all(
          color: Color(0xFFFA912C),
          width: 1.5,
        ),
        color: Colors.amber,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.amber.withOpacity(0.8),
            spreadRadius: 4,
            blurRadius: 4,
            offset: Offset(0, 0),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        '${widget.rank}',
        style: const TextStyle(
          color: Color(0xFFFA912C),
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return SlideTransition(
          position: _slideAnimation,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Container(
              margin: const EdgeInsets.only(bottom: 20),
              padding: EdgeInsets.all(screenWidth * 0.04),
              decoration: BoxDecoration(
                color: widget.isWinner
                    ? const Color(0xFFFFF8DC)
                    : Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(12),
                border: widget.isWinner
                    ? Border.all(color: const Color(0xFFFFD700), width: 4)
                    : null,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFD700).withOpacity(1),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Column(
                    children: [
                      Text(
                        'Rank',
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      _getRankIcon(),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Stack(
                    alignment: Alignment.topCenter,
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 18),
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.amber, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.amber.withOpacity(0.3),
                              blurRadius: 3,
                              spreadRadius: 3,
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.asset(widget.imagePath, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned(
                        top: -7,
                        child: Image.asset(
                          'assets/match_macking/crown.png',
                          width: 36,
                          height: 36,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      widget.playerName,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: widget.isMainPlayer
                            ? const Color(0xFF2E7D32)
                            : Colors.black87,
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Score',
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.score,
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: widget.isMainPlayer ? Colors.brown : Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  if (widget.winAmount != null && widget.winAmount != '0') ...[
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'WON',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            color: Colors.green,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.currency_rupee, // Using Rupee icon
                              color: Colors.green,
                              size: 16,
                            ),
                            Text(
                              widget.winAmount!,
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class CustomLeaderboardCard extends StatefulWidget {
  final int rank;
  final String playerName;
  final String score;
  final String profileImage;
  final bool isMainPlayer;
  final bool isHighlighted;
  final int animationDelay;
  final String? winAmount; // Added for constructor compatibility

  const CustomLeaderboardCard({
    super.key,
    required this.rank,
    required this.playerName,
    required this.score,
    required this.profileImage,
    required this.isMainPlayer,
    this.isHighlighted = false,
    this.animationDelay = 0,
    this.winAmount, // Added for constructor compatibility
  });

  @override
  State<CustomLeaderboardCard> createState() => _CustomLeaderboardCardState();
}

class _CustomLeaderboardCardState extends State<CustomLeaderboardCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(_controller);
    Future.delayed(Duration(milliseconds: widget.animationDelay), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color getCardBorderColor() =>
      widget.isHighlighted ? Colors.deepOrange : Colors.transparent;

  List<BoxShadow> getCardShadow() => [
    BoxShadow(
      color: Colors.black.withOpacity(0.15),
      blurRadius: 6,
      offset: const Offset(0, 3),
    ),
  ];

  Map<String, dynamic> getBadgeColors(int rank) {
    switch (rank) {
      case 2:
        return {'bg': const Color(0xFFC2C2C2), 'border': const Color(0xFF8B8B8B), 'text': const Color(0xFF8B8B8B)};
      case 3:
        return {'bg': const Color(0xFFFF8A3B), 'border': const Color(0xFF7C4119), 'text': const Color(0xFF7C4119)};
      case 4:
        return {'bg': AppColors.whiteColor, 'border': AppColors.background, 'text': AppColors.background};
      default:
        return {'bg': Colors.grey, 'border': Colors.black54, 'text': Colors.white};
    }
  }

  @override
  Widget build(BuildContext context) {
    final badgeStyle = getBadgeColors(widget.rank);

    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFE5F5FF),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: getCardBorderColor(), width: 2),
            boxShadow: getCardShadow(),
          ),
          child: Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: badgeStyle['bg'],
                  shape: BoxShape.circle,
                  border: Border.all(color: badgeStyle['border'], width: 1.5),
                ),
                alignment: Alignment.center,
                child: Text(
                  '${widget.rank}',
                  style: TextStyle(
                    color: badgeStyle['text'],
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.asset(
                  widget.profileImage,
                  width: 42,
                  height: 42,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.playerName,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
              Text(
                widget.score,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}