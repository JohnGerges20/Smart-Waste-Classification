import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../screens/welcome_page.dart';
import '../screens/home_page.dart';
import '../screens/classification_page.dart';
import '../screens/recycling_guide_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',

  // Route Guard
  redirect: (context, state) async {
    final prefs = await SharedPreferences.getInstance();

    final hasCompletedOnboarding =
        prefs.getBool('hasCompletedOnboarding') ?? false;

    final isWelcomePage = state.matchedLocation == '/';

    if (!hasCompletedOnboarding && !isWelcomePage) {
      return '/';
    }

    if (hasCompletedOnboarding && isWelcomePage) {
      return '/home';
    }

    return null;
  },

  routes: [
    // Welcome Page
    GoRoute(
      path: '/',
      builder: (context, state) => WelcomePage(
        onGetStarted: (name) async {
          final prefs = await SharedPreferences.getInstance();

          await prefs.setString('userName', name);
          await prefs.setBool('hasCompletedOnboarding', true);

          if (context.mounted) {
            context.go('/home');
          }
        },
      ),
    ),

    // Home Page
    GoRoute(path: '/home', builder: (context, state) => const HomePage()),

    // Classification Page
    GoRoute(
      path: '/classification',
      builder: (context, state) => const ClassificationPage(),
    ),

    // Recycling Guide Page
    GoRoute(
      path: '/recycling-guide/:wasteClass',
      builder: (context, state) {
        final wasteClass = state.pathParameters['wasteClass']!;

        return RecyclingGuidePage(wasteClass: wasteClass);
      },
    ),
  ],
);
