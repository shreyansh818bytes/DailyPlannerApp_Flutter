import 'dart:ui';

class SizeConfig {
  static double screenWidth =
      PlatformDispatcher.instance.views.first.physicalSize.width /
          PlatformDispatcher.instance.views.first.devicePixelRatio;
  static double screenHeight =
      PlatformDispatcher.instance.views.first.physicalSize.height /
          PlatformDispatcher.instance.views.first.devicePixelRatio;
}
