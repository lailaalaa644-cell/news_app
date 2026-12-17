import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news_app/core/routes/app_route_name.dart';
import 'package:news_app/features/home/presenter/screens/home.dart';
import 'package:news_app/features/splash/splash.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRouteName.splash:
      return MaterialPageRoute(
        builder: (context) => Splash(),
        settings: settings,
      );
    case AppRouteName.home:
      return MaterialPageRoute(
        builder: (context) => Home(),
        settings: settings,
      );

    default:
      return MaterialPageRoute(
        builder: (context) => Splash(),
        settings: settings,
      );
  }
}
