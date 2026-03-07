import 'package:go_router/go_router.dart';
import '../../features/hello/presentation/pages/hello_page.dart';
import '../../features/user/presentation/pages/user_list_page.dart';
import '../../features/auth/presentation/auth_page.dart';
import '../auth/auth_service.dart';

final authService = AuthService();

final appRouter = GoRouter(
  initialLocation: '/',
  refreshListenable: authService,
  redirect: (context, state) {
    final isAuthenticated = authService.isAuthenticated;
    final isAuthRoute = state.matchedLocation == '/auth';

    if (!isAuthenticated) {
      return isAuthRoute ? null : '/auth';
    }

    if (isAuthRoute) {
      return '/';
    }

    return null;
  },
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HelloPage()),
    GoRoute(path: '/users', builder: (context, state) => const UserListPage()),
    GoRoute(path: '/auth', builder: (context, state) => const AuthPage()),
  ],
);
