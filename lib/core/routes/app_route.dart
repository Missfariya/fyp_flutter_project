// lib/core/routes/app_routes.dart

import 'package:flutter/material.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/User/search_service_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String search = '/search';

  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    search: (context) => const SearchServiceScreen(),
  };
}
