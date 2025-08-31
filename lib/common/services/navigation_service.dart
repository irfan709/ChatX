import 'package:flutter/material.dart';

class NavigationService {
  static final GlobalKey<NavigatorState> navigationState =
  GlobalKey<NavigatorState>();

  static Future<dynamic> navigateNamed({
    required String route,
    Object? arguments,
  }) {
    if (!_isNavigatorAvailable()) return Future.value();

    if (arguments == null) {
      debugPrint(
          "[NavigationService] Warning: Navigating to '$route' with null arguments.");
    }

    return navigationState.currentState!.pushNamed(
      route,
      arguments: arguments,
    );
  }

  static Future<dynamic> navigateNamedAndRemoveUntil({
    required String route,
    Object? arguments,
  }) {
    if (!_isNavigatorAvailable()) return Future.value();

    if (arguments == null) {
      debugPrint(
          "[NavigationService] Warning: Navigating (and removing) to '$route' with null arguments.");
    }

    return navigationState.currentState!.pushNamedAndRemoveUntil(
      route,
          (route) => false,
      arguments: arguments,
    );
  }

  static void goBack() {
    if (!_isNavigatorAvailable()) return;

    if (navigationState.currentState!.canPop()) {
      navigationState.currentState!.pop();
    } else {
      debugPrint("[NavigationService] Warning: Nothing to pop.");
    }
  }

  static bool _isNavigatorAvailable() {
    if (navigationState.currentState == null) {
      debugPrint("[NavigationService] Error: Navigator is not initialized.");
      return false;
    }
    return true;
  }
}
