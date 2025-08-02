// --- GAME BOARD WIDGET ---
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class GameBoardWidget extends StatelessWidget {
  const GameBoardWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const Color darkSquareColor = Color(0xFF256182);
    const Color lightSquareColor = Color(0xFF01B0EF);
    const Color boardFrameColor = Color(0xFFC4894E);
    const Color woodSignColor = Color(0xFFC4894E);
    final double boardSize = MediaQuery.of(context).size.width - 16;

    return Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        Container(
          width: boardSize,
          height: boardSize,
          padding: const EdgeInsets.all(15.0),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [boardFrameColor, woodSignColor],
              begin: Alignment.topCenter,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10.0),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 100,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 10,
              ),
              itemBuilder: (context, index) {
                int row = index ~/ 10;
                int boardRow = 9 - row;
                int boardNumber =
                (boardRow % 2 == 0)
                    ? (boardRow * 10) + (index % 10) + 1
                    : (boardRow * 10) + (9 - (index % 10)) + 1;
                Color squareColor =
                (row + (index % 10)) % 2 == 0
                    ? darkSquareColor
                    : lightSquareColor;
                return Container(
                  color: squareColor,
                  child: Center(
                    child: Text(
                      '$boardNumber',
                      style: GoogleFonts.caveatBrush(
                        color: Colors.white,
                        fontSize: 25.03,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        Positioned(
          top: -35,
          child: ClipPath(
            clipper: TrapezoidClipper(inset: 40.0),
            child: Container(
              width: 250,
              height: 40,
              color: boardFrameColor,
              child: const Center(
                child: Text(
                  'Time Left : 30',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15.10,
                    fontFamily: 'MyCustomFont3',letterSpacing:  1.51,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -60,
          left: boardSize * 0.15,
          child: HangingSign(
            color: woodSignColor,
            coinAssets: const [
              'assets/Images/bluecoin.svg',
              'assets/Images/bluecoin.svg',
              'assets/Images/bluecoin.svg',
            ],
          ),
        ),
        Positioned(
          bottom: -60,
          right: boardSize * 0.15,
          child: HangingSign(
            color: woodSignColor,
            coinAssets: const [
              'assets/Images/greencoin.svg',
              'assets/Images/greencoin.svg',
              'assets/Images/greencoin.svg',
            ],
          ),
        ),
      ],
    );
  }
}

// --- HANGING SIGN WIDGET ---
class HangingSign extends StatelessWidget {
  final Color color;
  final List<String> coinAssets;
  const HangingSign({Key? key, required this.color, required this.coinAssets})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 2, height: 15, color: const Color(0xFFD1B187)),
            const SizedBox(width: 50),
            Container(width: 2, height: 15, color: const Color(0xFFD1B187)),
          ],
        ),
        Container(
          width: 70,
          height: 45,
          padding: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [color, Color.lerp(color, Colors.black, 0.2)!],
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children:
            coinAssets
                .map(
                  (asset) => SvgPicture.asset(asset, width: 18, height: 18),
            )
                .toList(),
          ),
        ),
      ],
    );
  }
}

// --- TRAPEZOID CLIPPER ---
class TrapezoidClipper extends CustomClipper<Path> {
  final double inset;
  TrapezoidClipper({this.inset = 40.0});

  @override
  Path getClip(Size size) {
    final path =
    Path()
      ..moveTo(inset, 0.0)
      ..lineTo(size.width - inset, 0.0)
      ..lineTo(size.width, size.height)
      ..lineTo(0.0, size.height)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
