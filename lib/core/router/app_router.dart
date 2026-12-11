import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/notices/presentation/screens/notices_screen.dart';

part 'app_router.g.dart';

/// The app has one screen today. go_router is set up anyway so new screens
/// (settings, profile ...) can be added without touching the app shell.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: NoticesScreen.path,
    routes: [
      GoRoute(
        path: NoticesScreen.path,
        builder: (context, state) => const NoticesScreen(),
      ),
    ],
  );
}
