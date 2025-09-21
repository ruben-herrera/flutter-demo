// navigation_service.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NavigationService {
  static final NavigationService _instance = NavigationService._internal();
  factory NavigationService() => _instance;
  NavigationService._internal();

  // No necesitamos navigatorKey con go_router
  // GoRouter maneja su propio contexto

  // Método para redirigir usando el contexto de go_router
  static void goTo(String route, {BuildContext? context}) {
    if (context != null) {
      context.go(route);
    } else {
      // Buscar el contexto en el árbol de widgets (menos recomendado)
      final navigatorKey = GlobalKey<NavigatorState>();
      navigatorKey.currentContext?.go(route);
    }
  }

  static void push(String route, {BuildContext? context}) {
    if (context != null) {
      context.push(route);
    } else {
      final navigatorKey = GlobalKey<NavigatorState>();
      navigatorKey.currentContext?.push(route);
    }
  }

  static void pop({BuildContext? context}) {
    if (context != null) {
      context.pop();
    } else {
      final navigatorKey = GlobalKey<NavigatorState>();
      navigatorKey.currentContext?.pop();
    }
  }
}