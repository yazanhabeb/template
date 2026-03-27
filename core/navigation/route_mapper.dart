 
import 'package:app_name/core/enums/splash_destination.dart';

class RouteMapper {

  static String mapSplash(SplashDestination dest) {
    switch (dest) {
      case SplashDestination.home:
        return '/notification';
      case SplashDestination.login:
        return '/login';
    }
  }
}