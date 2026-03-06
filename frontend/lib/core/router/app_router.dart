import 'package:go_router/go_router.dart';
import '../../features/hello/presentation/pages/hello_page.dart';
import '../../features/user/presentation/pages/user_list_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HelloPage()),
    GoRoute(path: '/users', builder: (context, state) => const UserListPage()),
  ],
);
