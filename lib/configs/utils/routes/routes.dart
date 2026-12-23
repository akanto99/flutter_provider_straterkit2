
import 'package:flutter/material.dart';
import 'package:flutter_provider_straterkit2/configs/utils/routes/routes_name.dart';
import 'package:flutter_provider_straterkit2/view/auth/login_view.dart';
import 'package:flutter_provider_straterkit2/view/navigation_bar.dart';
import 'package:flutter_provider_straterkit2/view/splash_screen/splash_view.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Onboarding & Auth
      case RoutesName.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case RoutesName.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      // Main App
      case RoutesName.navigationBar:
        final args = settings.arguments as int?;
        return MaterialPageRoute(
          builder: (_) => NavigationScreen(initialIndex: args ?? 0),
        );




      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) {
        return const Scaffold(body: Center(child: Text('No route defined')));
      },
    );
  }
}
