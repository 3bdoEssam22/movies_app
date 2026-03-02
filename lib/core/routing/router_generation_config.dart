import 'package:go_router/go_router.dart';
import 'package:movie_app/features/home/home_screen.dart';
import 'package:movie_app/features/splash_screen.dart';
import 'app_routes.dart';

class RouterGenerationConfig {
  static GoRouter createRouter() {
    return GoRouter(
      initialLocation: AppRoutes.spalashScreen,
      routes: [
        GoRoute(
          path: AppRoutes.spalashScreen,
          name: AppRoutes.spalashScreen,
          builder: (context, state) => SplashScreen(),
        ),
        GoRoute(
          path: AppRoutes.homeScreen,
          name: AppRoutes.homeScreen,
          builder: (context, state) => HomeScreen(),
        ),
      ],
    );
  }
}
