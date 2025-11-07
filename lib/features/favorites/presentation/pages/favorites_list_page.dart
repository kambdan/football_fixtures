import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/config/app_router.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../cubit/favorites_cubit.dart';
import '../cubit/favorites_state.dart';
import '../widgets/favorite_card.dart';

class FavoritesListPage extends StatelessWidget {
  const FavoritesListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorites'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(AppRouter.fixturesList),
        ),
      ),
      body: BlocConsumer<FavoritesCubit, FavoritesState>(
        listener: (context, state) {
          if (state is FavoritesDeleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
          if (state is FavoritesError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          if (state is FavoritesLoading) {
            return const LoadingView(message: 'Loading favorites...');
          }

          if (state is FavoritesError) {
            return ErrorView(
              message: state.message,
              onRetry: () => context.read<FavoritesCubit>().loadFavorites(),
            );
          }

          if (state is FavoritesLoaded) {
            if (state.favorites.isEmpty) {
              return EmptyView(
                message: 'No favorites yet',
                actionLabel: 'Browse Fixtures',
                onAction: () => context.go(AppRouter.fixturesList),
              );
            }

            return ListView.builder(
              itemCount: state.favorites.length,
              itemBuilder: (context, index) {
                final favorite = state.favorites[index];
                return FavoriteCard(
                  favorite: favorite,
                  onTap: () => context.go(
                    AppRouter.favoriteDetail.replaceAll(':id', favorite.id),
                  ),
                  onDelete: () => context.read<FavoritesCubit>().deleteFavorite(favorite.id),
                );
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go(AppRouter.createFavorite),
        icon: const Icon(Icons.add),
        label: const Text('Add Favorite'),
      ),
    );
  }
}
