import 'package:flutter/material.dart';
import 'routs_manager.dart';

class AppNavigation {
  AppNavigation._();

  static void pushNamed(
    BuildContext context, {
    required RoutesNameManager routesName,
  }) =>
      Navigator.pushNamed(context, routesName.routeName);

  static void pop(BuildContext context) => Navigator.pop(context);

  static void pushNamedAndRemoveUntil(
    BuildContext context, {
    required RoutesNameManager routesName,
  }) =>
      Navigator.pushNamedAndRemoveUntil(
        context,
        routesName.routeName,
        (route) => true,
      );
}
