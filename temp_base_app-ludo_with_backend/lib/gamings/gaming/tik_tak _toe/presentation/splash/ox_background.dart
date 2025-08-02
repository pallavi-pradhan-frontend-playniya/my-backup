import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/theme/app_background_color.dart';

// SVG Strings (Direct use, no assets needed)
const String oSvg = '''<svg xmlns="http://www.w3.org/2000/svg" width="81" height="132" viewBox="0 0 81 132" fill="none"><path d="M27.4915 1.27405C27.0025 1.95865 27.7849 2.34985 29.7409 2.34985C34.0441 2.34985 33.4573 3.91465 28.9585 4.69705C24.0685 5.47945 21.6235 8.02226 26.3179 7.43546C39.1298 5.96845 57.9074 17.5089 64.5578 31.1031C67.2962 36.7755 69.9368 47.7292 69.9368 53.8906C70.0346 70.6144 58.3964 97.7051 45.4868 111.006C34.2397 122.449 26.0245 120.884 18.2983 105.529C13.5061 96.2381 11.8435 85.5778 12.5281 69.343C12.9193 60.9322 13.7995 53.7928 14.7775 50.761C16.3423 45.8709 16.9291 42.0567 17.5159 33.6459C17.8093 29.2449 18.2983 27.2889 20.3521 23.1813C22.5037 18.6825 20.2543 20.1495 16.2445 25.8219C11.0611 33.2547 6.07328 43.8171 3.23708 53.7928C1.28107 60.541 0.987671 63.6706 0.987671 79.123C0.987671 98.5853 1.57447 101.617 8.02929 113.94C12.1369 121.96 17.1247 126.85 23.7751 129.392C30.3277 132.033 36.1958 132.033 42.2594 129.392C49.0076 126.458 52.724 123.329 57.4184 116.483C69.5456 98.8787 75.6092 85.6756 78.8366 70.321C81.1839 58.9762 81.1839 51.3478 78.7389 40.8831C74.4356 22.6923 66.2204 11.9343 50.4746 4.50145C44.7044 1.76305 41.7704 0.980637 35.7067 0.589447C30.7189 0.296036 27.8827 0.491638 27.4915 1.27405Z" fill="white" fill-opacity="0.09"/></svg>''';
const String xSvg = '''<svg xmlns="http://www.w3.org/2000/svg" width="94" height="146" viewBox="0 0 94 146" fill="none"><path d="M85.5914 12.2618C80.7992 24.2913 65.9336 53.7291 59.381 64.1938C57.6206 67.1278 55.5667 70.3552 55.0777 71.431C54.4909 72.5068 53.6107 73.2892 53.1217 73.2892C52.6327 73.1914 49.9921 67.4212 47.2537 60.5751C44.5153 53.6313 39.7231 41.6019 36.6913 33.7779C32.4859 23.3133 30.2365 19.01 28.0849 17.1518C26.5201 15.7826 23.8795 13.4354 22.3147 11.8706C18.9895 8.64322 18.9895 8.54543 20.9455 18.1298C24.7597 36.2229 34.8331 66.541 41.5813 79.9396C42.8527 82.4824 43.9285 85.3186 43.9285 86.1988C43.9285 88.2526 27.3025 108.888 20.2609 115.637C6.76443 128.546 -0.570584 136.664 1.77662 136.175L4.02603 135.588L1.97222 137.837C0.309618 139.598 0.114017 140.282 1.09202 141.163C2.07002 141.847 4.12383 140.967 9.11164 137.642C12.828 135.099 16.5445 132.556 17.4247 132.067C18.2071 131.48 26.1289 123.95 34.8331 115.245L50.7745 99.4018L53.8063 105.465C59.0876 115.93 76.3982 143.314 77.8652 143.314C78.5498 143.314 79.1366 142.727 79.1366 142.043C79.1366 141.456 80.0168 141.945 80.9948 143.216C82.7552 145.564 82.853 145.564 83.4398 143.51C83.9288 142.238 83.2442 139.696 81.5816 136.37C80.1146 133.632 78.8432 130.6 78.6476 129.72C78.5498 128.84 74.4422 120.624 69.5522 111.529C56.5448 86.9812 56.8382 90.4042 66.8138 75.6364C78.7454 57.9345 87.5474 39.8415 91.7528 24.5847C93.3176 18.9122 93.5132 16.8584 92.7308 13.2398C92.144 10.7948 91.3616 6.88281 91.0682 4.43781L90.3836 0.0368042L85.5914 12.2618Z" fill="white" fill-opacity="0.09"/></svg>''';



class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {



  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;


    return Container(
      child: Stack(
        children: [
     BackgroundColor(),BackgroundEffectq(),
          BackgroundColor(),BackgroundEffectq(),
          Positioned.fill(child: BackgroundEffectq()),

          // Main content

        ],
      ),
    );
  }
}

// Score Box Widget

class BackgroundEffectq extends StatelessWidget {
  const BackgroundEffectq({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double cellW = size.width / 4;
    final double cellH = size.height / 5;
    List<Widget> svgWidgets = [];

    for (int i = 0; i < 4; i++) {
      for (int j = 0; j < 5; j++) {
        final isO = (i + j) % 2 == 0;
        svgWidgets.add(Positioned(
          left: i * cellW,
          top: j * cellH,
          child: Opacity(
            opacity: 0.2,
            child: SvgPicture.string(
              isO ? oSvg : xSvg,
              width: cellW,
              height: cellH,
              fit: BoxFit.contain,
            ),
          ),
        ));
      }
    }
    return Stack(children: svgWidgets);
  }
}


