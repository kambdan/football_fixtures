import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../features/favorites/presentation/cubit/favorites_cubit.dart';
import '../../features/favorites/presentation/pages/create_favorite_page.dart';
import '../../features/favorites/presentation/pages/favorite_detail_page.dart';
import '../../features/favorites/presentation/pages/favorites_list_page.dart';
import '../../features/fixtures/presentation/cubit/fixtures_cubit.dart';
import '../../features/fixtures/presentation/pages/fixtures_list_page.dart';
import 'injection_container.dart';

/// Application routes configuration
class AppRouter {
  static const String fixturesList = '/';
  static const String favoritesList = '/favorites';
  static const String createFavorite = '/favorites/new';
  static const String favoriteDetail = '/favorites/:id';

  static final GoRouter router = GoRouter(
    initialLocation: fixturesList,
    routes: [
      // Fixtures List Route - /api-list as per requirements
      GoRoute(
        path: fixturesList,
        name: 'fixtures-list',
        builder: (context, state) => BlocProvider(
          create: (_) => sl<FixturesCubit>()..loadFixtures(),
          child: const FixturesListPage(),
        ),
      ),

      // Favorites List Route - /prefs as per requirements
      GoRoute(
        path: favoritesList,
        name: 'favorites-list',
        builder: (context, state) => BlocProvider(
          create: (_) => sl<FavoritesCubit>()..loadFavorites(),
          child: const FavoritesListPage(),
        ),
      ),

      // Create Favorite Route - /prefs/new as per requirements
      GoRoute(
        path: createFavorite,
        name: 'create-favorite',
        builder: (context, state) {
          // Get fixtureId from query parameters
          final fixtureId = state.uri.queryParameters['fixtureId'];
          
          // Get all cubits needed for this page
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) => sl<FixturesCubit>()..loadFixtures(),
              ),
              BlocProvider(
                create: (_) => sl<FavoritesCubit>(),
              ),
            ],
            child: CreateFavoritePage(preselectedFixtureId: fixtureId != null ? int.tryParse(fixtureId) : null),
          );
        },
      ),

      // Favorite Detail Route - /prefs/:id as per requirements
      GoRoute(
        path: favoriteDetail,
        name: 'favorite-detail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return BlocProvider(
            create: (_) => sl<FavoritesCubit>()..loadFavorites(),
            child: FavoriteDetailPage(favoriteId: id),
          );
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text('Page not found: ${state.uri}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go(fixturesList),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
}
