import 'package:go_router/go_router.dart';
import 'package:hi_nime/features/bottom_navbar/presentation/main_screen.dart';
import 'package:hi_nime/features/dashboard/presentation/screen/dashboard_screen.dart';
import 'package:hi_nime/features/watch_list/presentation/screen/watch_list_screen.dart';

class AppRoutes {
  static final GoRouter router = GoRouter(
    initialLocation: MainScreen.route,
    // Daftar semua rute
    routes: <GoRoute>[
      GoRoute(
        path: MainScreen.route,
        name: MainScreen.route,
        builder: (context, state) => const MainScreen(),
      ),
      GoRoute(
        path: DashboardScreen.routeName,
        name: DashboardScreen.routeName,
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: WatchListScreen.routeName,
        name: WatchListScreen.routeName,
        builder: (context, state) => const WatchListScreen(),
      ),
    ],
  );
}
