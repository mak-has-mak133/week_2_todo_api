import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../screens/add_task_screen.dart';
import '../screens/edit_task_screen.dart'; // ✅ new import
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/register_screen.dart';

class AppRouter {
  static GoRouter router(AuthProvider authProvider) {
    return GoRouter(
      refreshListenable: authProvider,
      initialLocation: '/login',
      redirect: (context, state) {
        final auth = context.read<AuthProvider>();

        if (auth.isLoading) return null;

        final location = state.matchedLocation;

        if (auth.isLoggedIn) {
          if (location == '/login' || location == '/register') return '/home';
          return null;
        }

        if (auth.hasPassword) {
          if (location != '/login') return '/login';
          return null;
        }

        if (location != '/register') return '/register';
        return null;
      },
      routes: [
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/register',
          builder: (context, state) => const RegisterScreen(),
        ),
        GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
        GoRoute(
          path: '/add',
          builder: (context, state) => const AddTaskScreen(),
        ),

        GoRoute(
          path: '/edit',
          builder: (context, state) {
            final extra = state.extra as Map<String, dynamic>;
            return EditTaskScreen(
              taskId: extra['id'] as int,
              currentTitle: extra['title'] as String,
            );
          },
        ),
      ],
    );
  }
}
