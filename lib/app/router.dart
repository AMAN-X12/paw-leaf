import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import '../presentation/screens/login_screen.dart';
import '../presentation/screens/home_screen.dart';
import '../presentation/screens/add_item_screen.dart';
import '../presentation/screens/item_detail_screen.dart';
import '../presentation/screens/reminders_screen.dart';
import '../presentation/screens/add_reminder_screen.dart';
import '../presentation/screens/care_log_screen.dart';
import '../presentation/screens/photo_timeline_screen.dart';
import '../presentation/screens/discover_screen.dart';
import '../presentation/screens/species_care_screen.dart';
import '../presentation/screens/settings_screen.dart';
import '../presentation/widgets/app_shell.dart';

// Tells GoRouter to check the guard again when the user logs in or out.
class _AuthRefresh extends ChangeNotifier {
  _AuthRefresh(Stream<User?> stream) {
    _sub = stream.listen((_) => notifyListeners());
  }
  late final StreamSubscription<User?> _sub;

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}

final appRouter = GoRouter(
  initialLocation: '/login',
  refreshListenable: _AuthRefresh(FirebaseAuth.instance.authStateChanges()),
  // LOGIN GUARD: logged-out users can only see /login
  redirect: (context, state) {
    final loggedIn = FirebaseAuth.instance.currentUser != null;
    final onLogin = state.matchedLocation == '/login';
    if (!loggedIn && !onLogin) return '/login';
    if (loggedIn && onLogin) return '/home';
    return null;
  },
  routes: [
    // 1. Login / Sign Up
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),

    // Tab screens: share the bottom navigation bar.
    ShellRoute(
      builder: (context, state, child) {
        return AppShell(location: state.uri.path, child: child);
      },
      routes: [
        // 2. My Care (Home)
        GoRoute(
          path: '/home',
          builder: (context, state) => const HomeScreen(),
        ),
        // 5. Reminders 
        GoRoute(
          path: '/reminders',
          builder: (context, state) => const RemindersScreen(),
        ),
        // 9. Discover
        GoRoute(
          path: '/discover',
          builder: (context, state) => const DiscoverScreen(),
        ),
        // 11. Settings
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsScreen(),
        ),
      ],
    ),

    // 3. Add / Edit pet or plant
    // (optional `extra` map pre-fills the form: {'type': 'Plant', 'species': '...'})
    GoRoute(
      path: '/items/new',
      builder: (context, state) {
        final extra = state.extra;
        return AddItemScreen(
          prefill: extra is Map<String, String> ? extra : null,
        );
      },
    ),
    GoRoute(
      path: '/items/:id',
      builder: (context, state) =>
          ItemDetailScreen(itemId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/items/:id/edit',
      builder: (context, state) =>
          AddItemScreen(itemId: state.pathParameters['id']),
    ),

    // 7. Care Log
    GoRoute(
      path: '/items/:id/log',
      builder: (context, state) =>
          CareLogScreen(itemId: state.pathParameters['id']!),
    ),

    // 8. Photo Timeline
    GoRoute(
      path: '/items/:id/photos',
      builder: (context, state) =>
          PhotoTimelineScreen(itemId: state.pathParameters['id']!),
    ),

    // 6. Add / Edit Reminder ('new' must come before ':id')
    GoRoute(
      path: '/reminders/new',
      builder: (context, state) => AddReminderScreen(
        itemId: state.uri.queryParameters['itemId'],
      ),
    ),
    GoRoute(
      path: '/reminders/:id',
      builder: (context, state) =>
          AddReminderScreen(reminderId: state.pathParameters['id']),
    ),

    // 10. Species Care Tips
    GoRoute(
      path: '/discover/:speciesId',
      builder: (context, state) =>
          SpeciesCareScreen(speciesId: state.pathParameters['speciesId']!),
    ),
  ],
);
