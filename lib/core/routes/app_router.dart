import 'package:flutter/material.dart';
import 'package:news_app/core/routes/page_routs_name.dart';
import 'package:news_app/modules/home/view/home_view.dart';
import 'package:news_app/modules/splash/pages/splash_view.dart';

abstract class AppRouter {

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case PageRoutsName.initial:
        return MaterialPageRoute(builder: (context) => const SplashView(),);

      case PageRoutsName.home:
        return MaterialPageRoute(builder: (context) => const HomeView(),);


      default:
        return MaterialPageRoute(builder: (context) => const Scaffold(),);
    }
  }
}