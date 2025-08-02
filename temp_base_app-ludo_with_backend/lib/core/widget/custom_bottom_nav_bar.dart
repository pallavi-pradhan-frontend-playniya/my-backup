import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatefulWidget {
  final Function(String selectedLabel)? onItemSelected;

  const CustomBottomNavBar({Key? key, this.onItemSelected}) : super(key: key);

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  int centerIndex = 2;
  int selectedIndex = 2;

  final List<IconData> _icons = [
    Icons.group,
    Icons.sports_cricket,
    Icons.sports_esports,
    Icons.comment,
    Icons.account_balance_wallet,
  ];

  final List<String> _labels = ['R&E', 'Fantasy', 'Games', 'Opinion', 'Wallet'];
  final List<int> swappableIndexes = [1, 2, 3];

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Container(
          height: 70,
          decoration: const BoxDecoration(
            color: Color(0xFF4E9AA8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_icons.length, (index) {
              if (index == centerIndex) {
                return SizedBox(width: width / _icons.length);
              }

              return GestureDetector(
                onTap: () {
                  if (swappableIndexes.contains(index)) {
                    setState(() {
                      final tempIcon = _icons[centerIndex];
                      final tempLabel = _labels[centerIndex];

                      _icons[centerIndex] = _icons[index];
                      _labels[centerIndex] = _labels[index];

                      _icons[index] = tempIcon;
                      _labels[index] = tempLabel;

                      selectedIndex = centerIndex;
                      widget.onItemSelected?.call(_labels[centerIndex]);
                    });
                  } else {
                    setState(() {
                      selectedIndex = index;
                      widget.onItemSelected?.call(_labels[index]);
                    });
                  }
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(_icons[index], color: Colors.white, size: 26),
                    const SizedBox(height: 4),
                    Text(_labels[index], style: const TextStyle(color: Colors.white, fontSize: 12)),
                  ],
                ),
              );
            }),
          ),
        ),
        // Center floating icon
        Positioned(
          top: -36,
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = centerIndex;
                widget.onItemSelected?.call(_labels[centerIndex]);
              });
            },
            child: Column(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF2E2C55),
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                  child: Center(
                    child: Icon(
                      _icons[centerIndex],
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _labels[centerIndex],
                  style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}