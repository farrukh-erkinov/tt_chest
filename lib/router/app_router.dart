import 'package:auto_route/auto_route.dart';
import 'package:tt_chest/pages/page1.dart';
import 'package:tt_chest/pages/page2.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends _$AppRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          path: '/',
          page: Page1Route.page,
          initial: true,
        ),
        AutoRoute(
          path: '/page2',
          page: Page2Route.page,
        ),
      ];
}
