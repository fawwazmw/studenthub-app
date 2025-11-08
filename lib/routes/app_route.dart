import 'package:auto_route/auto_route.dart';

import '../features/authentication/presentation/screens/login_screen.dart';
import '../features/authentication/presentation/screens/register_screen.dart';
import '../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../features/home/presentation/screens/home_tabs_screen.dart';
import '../features/notes/presentation/screens/notes_screen.dart';
import '../features/tasks/presentation/screens/tasks_screen.dart';
import '../features/wellbeing/presentation/screens/wellbeing_screen.dart';
import '../features/profile/presentation/screens/profile_screen.dart';
import '../features/splash/presentation/screens/splash_screen.dart';

part 'app_route.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: SplashRoute.page, path: '/', initial: true),
        AutoRoute(page: LoginRoute.page, path: '/login'),
        AutoRoute(page: RegisterRoute.page, path: '/register'),
        AutoRoute(page: HomeTabsRoute.page, path: '/app'),
        AutoRoute(page: NotesRoute.page, path: '/notes'),
        AutoRoute(page: TasksRoute.page, path: '/tasks'),
        AutoRoute(page: WellbeingRoute.page, path: '/wellbeing'),
        AutoRoute(page: ProfileRoute.page, path: '/profile'),
        AutoRoute(page: DashboardRoute.page, path: '/dashboard'),
      ];
}
