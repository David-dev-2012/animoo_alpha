import 'package:flutter/material.dart';
import '../../views/login/screen/login_screen.dart';
import '../../views/sign_up/screen/sign_up_screen.dart';
import '../unknown_rout_page.dart';

class RoutsManager {
  RoutsManager._();
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    Widget page;

    if (settings.name == RoutesNameManager.login.routeName) {
      page = LoginScreen();
    } else if (settings.name == RoutesNameManager.signUp.routeName) {
      page = SignUpScreen();
    } else {
      page = UnknownRoutPage();
    }
    return MaterialPageRoute(builder: (context) => page, settings: settings);
  }
}

enum RoutesNameManager {
  login("/"),
  signUp("/singUp");

  final String routeName;

  const RoutesNameManager(this.routeName);
}
