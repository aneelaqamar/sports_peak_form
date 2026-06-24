import 'package:go_router/go_router.dart';
import 'package:peak_form/core/features/auth/presentation/login_screen.dart';
import 'package:peak_form/core/features/home/presentation/home_shell.dart';
import 'package:peak_form/core/features/splash/presentation/splash_screen.dart';

/// App-wide router. Kept intentionally simple (two top-level routes) since
/// most in-feature navigation (session player, post detail, leaderboard,
/// etc.) is pushed directly via `Navigator` from within each feature
/// module. Expand this with named/deep-linkable routes per feature as the
/// backend and push-notification deep links come online.
final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(path: '/', builder: (context, state) => const LoginScreen()),
    GoRoute(path: '/home', builder: (context, state) => const HomeShell()),
  ],
); // GoRouter
