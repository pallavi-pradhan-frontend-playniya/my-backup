import 'package:flutter/widgets.dart';

class SizeConfig {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
    // Design dimensions based on iPhone X/XS
    static const double designWidth = 375.0;
    static const double designHeight = 812.0;
  static late double screenHeight;
  static bool _initialized = false;
  static void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;
    _initialized = true;
  }
    static double getWidth(double inputWidth) => (inputWidth / designWidth) * screenWidth;
    static double getHeight(double inputHeight) => (inputHeight / designHeight) * screenHeight;
}

class ScreenSizeConfig {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;
  static late double blockSizeHorizontal;
  static late double blockSizeVertical;
  static bool _initialized = false;

  static void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;
    blockSizeHorizontal = screenWidth / 100;
    blockSizeVertical = screenHeight / 100;
    _initialized = true;
     }

    /// Returns true if the class has been initialized
    static bool get isInitialized => _initialized;

   /// Gets a width as a percentage of screen width
    static double getWidthPercentage(double percentage) {
        assert(_initialized, 'ScreenSizeConfig.init must be called first');
        return blockSizeHorizontal * percentage;
      }

    /// Gets a height as a percentage of screen height
    static double getHeightPercentage(double percentage) {
        assert(_initialized, 'ScreenSizeConfig.init must be called first');
        return blockSizeVertical * percentage;
  }
}

