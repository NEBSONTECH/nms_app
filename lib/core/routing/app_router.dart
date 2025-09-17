import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/bills/presentation/pages/bills_page.dart';
import '../../features/topup/presentation/pages/topup_page.dart';
import '../../features/rental/presentation/pages/rental_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/bills',
        builder: (context, state) => const BillsPage(),
      ),
      GoRoute(
        path: '/topup',
        builder: (context, state) => const TopUpPage(),
      ),
      GoRoute(
        path: '/rental',
        builder: (context, state) => const RentalPage(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Erreur')),
      body: Center(
        child: Text('Page non trouvée: ${state.uri.toString()}'),
      ),
    ),
  );
}
