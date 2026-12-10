import 'package:go_router/go_router.dart';
import 'package:notice_101/features/notices/presentation/pages/notices_page.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

abstract final class AppRoutes {
  static const String notices = '/';
}

/// One route today: notices open in place, so there is no detail screen.
/// go_router keeps deep links and new screens cheap to add later.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final router = GoRouter(
    initialLocation: AppRoutes.notices,
    routes: [
      GoRoute(
        path: AppRoutes.notices,
        name: 'notices',
        builder: (context, state) => const NoticesPage(),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}
