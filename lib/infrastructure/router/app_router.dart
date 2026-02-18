import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/auth/presentation/pages/register_page.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/register',
    routes: [GoRoute(path: '/register', builder: (_, __) => RegisterPage())],
  );
});
