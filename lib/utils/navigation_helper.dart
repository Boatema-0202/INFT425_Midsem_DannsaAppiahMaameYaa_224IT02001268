import 'package:flutter/material.dart';

/// Reduces repeated [Navigator.push] + [MaterialPageRoute] boilerplate.
class NavigationHelper {
  NavigationHelper._();

  static Future<T?> push<T>(BuildContext context, Widget page) {
    return Navigator.of(context).push<T>(
      MaterialPageRoute(builder: (_) => page),
    );
  }
}
