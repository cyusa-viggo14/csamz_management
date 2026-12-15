import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/app_theme.dart';
import 'models/user_model.dart';
import 'pages/dashboard_page.dart';
import 'pages/errors/not_found_page.dart';
import 'pages/splash_page.dart';
import 'pages/users/user_form_page.dart';
import 'pages/users/user_list_page.dart';

void main() {
  runApp(const CsAMZApp());
}

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    // Splash screen
    GoRoute(
      path: '/',
      builder: (_, __) => const SplashPage(),
    ),

    // Main SPA Shell (persistent navigation rail)
    ShellRoute(
      builder: (context, state, child) => DashboardPage(child: child),
      routes: [
        GoRoute(
          path: '/users',
          builder: (_, __) => const UserListPage(),
          routes: [
            GoRoute(
              path: 'new',
              builder: (_, __) => const UserFormPage(),
            ),
            GoRoute(
              path: ':id/edit',
              builder: (_, state) => UserFormPage(
                existing: state.extra as UserModel?,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
  errorBuilder: (_, __) => const NotFoundPage(),
);

class CsAMZApp extends StatelessWidget {
  const CsAMZApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'CSAMZ Management',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: _router,
    );
  }
}