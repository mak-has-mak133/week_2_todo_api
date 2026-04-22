import 'package:go_router/go_router.dart';
import 'package:normal_task/providers/auth_provider.dart';
import 'package:normal_task/screens/home_screen.dart';
import 'package:normal_task/screens/logoin_screen.dart';
import 'package:normal_task/screens/register_screen.dart';

class AppRouter {
  static GoRouter router(AuthProvider authProvider) {
    return GoRouter(
      refreshListenable: authProvider,
      initialLocation: '/login',
      redirect: (context, state) {
        final auth = authProvider;

        // Still loading SharedPreferences — stay put
        if (auth.isLoading) return null;

        final isLoggedIn = auth.isLoggedIn;
        final hasPassword = auth.hasPassword;
        final location = state.matchedLocation;

        // Logged in → always go home
        if (isLoggedIn) {
          if (location != '/home') return '/home';
          return null;
        }

        // Not logged in, has password → go to login
        if (hasPassword) {
          if (location != '/login') return '/login';
          return null;
        }

        // No password yet → go to register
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
      ],
    );
  }
}
