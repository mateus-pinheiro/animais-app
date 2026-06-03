import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/bestiary/presentation/bestiary_page.dart';
import '../../features/invite_flow/presentation/auth_page.dart';
import '../../features/invite_flow/presentation/flows_page.dart';
import '../../features/invite_flow/presentation/invite_opening_page.dart';
import '../../features/invite_flow/presentation/selector_page.dart';
import '../../features/invite_flow/presentation/verdict_page.dart';
import '../../features/invite_flow/presentation/welcome_page.dart';
import '../../features/invites/presentation/invites_page.dart';
import '../../features/profile/presentation/profile_page.dart';
import '../shell/app_shell.dart';
import 'routes.dart';

/// App router. The three tabs live under a [StatefulShellRoute]; the invite
/// flow and edge states are top-level routes addressed by token, so wiring a
/// real deep link later is just a matter of pointing the platform at them.
GoRouter createRouter() {
  final GlobalKey<NavigatorState> rootKey = GlobalKey<NavigatorState>();

  return GoRouter(
    navigatorKey: rootKey,
    initialLocation: Routes.bestiary,
    routes: <RouteBase>[
      StatefulShellRoute.indexedStack(
        builder: (BuildContext context, GoRouterState state, StatefulNavigationShell shell) {
          return AppShell(navigationShell: shell);
        },
        branches: <StatefulShellBranch>[
          StatefulShellBranch(routes: <RouteBase>[
            GoRoute(path: Routes.bestiary, builder: (_, _) => const BestiaryPage()),
          ]),
          StatefulShellBranch(routes: <RouteBase>[
            GoRoute(path: Routes.invites, builder: (_, _) => const InvitesPage()),
          ]),
          StatefulShellBranch(routes: <RouteBase>[
            GoRoute(path: Routes.you, builder: (_, _) => const ProfilePage()),
          ]),
        ],
      ),
      GoRoute(
        path: Routes.flows,
        parentNavigatorKey: rootKey,
        builder: (_, _) => const FlowsPage(),
      ),
      GoRoute(
        path: Routes.invite,
        parentNavigatorKey: rootKey,
        builder: (BuildContext context, GoRouterState state) =>
            InviteOpeningPage(token: state.pathParameters['token']!),
        routes: <RouteBase>[
          GoRoute(
            path: 'verdict',
            parentNavigatorKey: rootKey,
            builder: (BuildContext context, GoRouterState state) =>
                VerdictPage(token: state.pathParameters['token']!),
          ),
          GoRoute(
            path: 'selector',
            parentNavigatorKey: rootKey,
            builder: (BuildContext context, GoRouterState state) =>
                SelectorPage(token: state.pathParameters['token']!),
          ),
          GoRoute(
            path: 'auth',
            parentNavigatorKey: rootKey,
            builder: (BuildContext context, GoRouterState state) => AuthPage(
              token: state.pathParameters['token']!,
              animalName: state.uri.queryParameters['animal'] ?? '',
              animalId: state.uri.queryParameters['animalId'] ?? '',
            ),
          ),
          GoRoute(
            path: 'welcome',
            parentNavigatorKey: rootKey,
            builder: (BuildContext context, GoRouterState state) => WelcomePage(
              token: state.pathParameters['token']!,
              animalName: state.uri.queryParameters['animal'] ?? '',
              animalId: state.uri.queryParameters['animalId'] ?? '',
            ),
          ),
        ],
      ),
    ],
  );
}
