import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:protein/common/layout/adaptive_shell.dart';
import 'package:protein/common/widgets/app_scaffold.dart';
import 'package:protein/features/protein/presentation/view/favorites_screen.dart';
import 'package:protein/features/protein/presentation/view/protein_detail_screen.dart';
import 'package:protein/features/protein/presentation/view/protein_home_screen.dart';
import 'package:protein/l10n/app_localizations.dart';

abstract final class AppRoutes {
  static const String list = '/';
  static const String favorites = '/favorites';
  static String detail(String accession) => '/protein/$accession';

  static const Duration _transition = Duration(milliseconds: 300);

  static final GoRouter router = _create();

  static GoRouter _create() {
    GoRouter.optionURLReflectsImperativeAPIs = true;
    return GoRouter(
      initialLocation: list,
      routes: [
        ShellRoute(
          builder: (context, state, child) => AdaptiveShell(child: child),
          routes: [
            GoRoute(
              path: list,
              pageBuilder: (context, state) =>
                  _page(state, const ProteinHomeScreen()),
              routes: [
                GoRoute(
                  path: 'favorites',
                  pageBuilder: (context, state) =>
                      _page(state, const FavoritesScreen()),
                ),
                GoRoute(
                  path: 'protein/:accession',
                  pageBuilder: (context, state) {
                    final accession = state.pathParameters['accession']!;
                    return _page(
                      state,
                      ProteinDetailScreen(
                        key: ValueKey(accession),
                        accession: accession,
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ],
      errorBuilder: (context, state) => const _NotFoundScreen(),
    );
  }

  static Page<void> _page(GoRouterState state, Widget child) {
    return CustomTransitionPage(
      key: state.pageKey,
      transitionDuration: _transition,
      reverseTransitionDuration: _transition,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = animation.drive(CurveTween(curve: Curves.easeOutCubic));
        return SlideTransition(
          position: Tween(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(curved),
          child: SlideTransition(
            position: Tween(
              begin: Offset.zero,
              end: const Offset(-0.3, 0),
            ).animate(secondaryAnimation),
            child: FadeTransition(opacity: curved, child: child),
          ),
        );
      },
    );
  }
}

class _NotFoundScreen extends StatelessWidget {
  const _NotFoundScreen();

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Center(child: Text(AppLocalizations.of(context).pageNotFound)),
    );
  }
}
