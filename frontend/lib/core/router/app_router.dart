import 'package:go_router/go_router.dart';
import '../../features/welcome/presentation/welcome_page.dart';
import '../../features/home/presentation/home_page.dart';
import '../auth/auth_provider.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  refreshListenable: authService,
  redirect: (context, state) {
    final isAuthenticated = authService.isAuthenticated;
    final isOnWelcome = state.matchedLocation == '/';
    final isOnHome = state.matchedLocation == '/home';

    // If authenticated and on welcome, redirect to home
    if (isAuthenticated && isOnWelcome) {
      return '/home';
    }

    // If not authenticated and on home, redirect to welcome
    if (!isAuthenticated && isOnHome) {
      return '/';
    }

    return null;
  },
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const WelcomePage(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomePage(),
    ),
  ],
);
