import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NavigationService {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static NavigatorState get navigator => navigatorKey.currentState!;

  static void push(String path) {
    navigator.pushNamed(path);
  }

  static void pushReplacement(String path) {
    navigator.pushReplacementNamed(path);
  }

  static void pop() {
    navigator.pop();
  }

  static void popUntil(String path) {
    navigator.popUntil(ModalRoute.withName(path));
  }

  static void go(String path) {
    navigator.pushNamedAndRemoveUntil(path, (route) => false);
  }

  static void goBack() {
    if (navigator.canPop()) {
      navigator.pop();
    }
  }

  static bool canPop() {
    return navigator.canPop();
  }
}
