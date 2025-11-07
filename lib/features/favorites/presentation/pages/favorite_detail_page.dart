import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/config/app_router.dart';
import '../../../../core/config/app_theme.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/loading_view.dart';
import '../cubit/favorites_cubit.dart';
import '../cubit/favorites_state.dart';

class FavoriteDetailPage extends StatelessWidget {
  final String favoriteId;

  const FavoriteDetailPage({super.key, required this.favoriteId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Detail'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(AppRouter.favoritesList),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _showDeleteDialog(context),
          ),
        ],
      ),
      body: BlocConsumer<FavoritesCubit, FavoritesState>(
        listener: (context, state) {
          if (state is FavoritesDeleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
            context.go(AppRouter.favoritesList);
          }
        },
        builder: (context, state) {
          if (state is FavoritesLoading) {
            return const LoadingView();
          }

          if (state is FavoritesLoaded) {
            final favorite = state.favorites.firstWhere(
              (f) => f.id == favoriteId,
              orElse: () => throw Exception('Favorite not found'),
            );

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            favorite.customName,
                            style: AppTheme.heading2,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Added ${DateFormatter.formatRelative(favorite.createdAt)}',
                            style: AppTheme.caption,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              CachedNetworkImage(
                                imageUrl: favorite.fixture.homeTeamLogo,
                                width: 60,
                                height: 60,
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Text(
                                  favorite.fixture.homeTeamName,
                                  style: AppTheme.heading3,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          if (favorite.fixture.homeGoals != null)
                            Text(
                              '${favorite.fixture.homeGoals} - ${favorite.fixture.awayGoals}',
                              style: AppTheme.heading1,
                            )
                          else
                            const Text('vs', style: AppTheme.heading3),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              CachedNetworkImage(
                                imageUrl: favorite.fixture.awayTeamLogo,
                                width: 60,
                                height: 60,
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Text(
                                  favorite.fixture.awayTeamName,
                                  style: AppTheme.heading3,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _DetailCard(
                    title: 'Match Details',
                    children: [
                      _DetailRow('League', favorite.fixture.leagueName),
                      _DetailRow('Date', DateFormatter.formatDateTime(favorite.fixture.date)),
                      _DetailRow('Venue', '${favorite.fixture.venueName}, ${favorite.fixture.venueCity}'),
                      _DetailRow('Status', favorite.fixture.status),
                      if (favorite.fixture.referee != null)
                        _DetailRow('Referee', favorite.fixture.referee!),
                    ],
                  ),
                ],
              ),
            );
          }

          return const Center(child: Text('Favorite not found'));
        },
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Favorite'),
        content: const Text('Are you sure you want to delete this favorite?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<FavoritesCubit>().deleteFavorite(favoriteId);
            },
            child: const Text('Delete', style: TextStyle(color: AppTheme.errorColor)),
          ),
        ],
      ),
    );
  }
}

class _DetailCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _DetailCard({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTheme.heading3),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(label, style: AppTheme.bodyMedium.copyWith(fontWeight: FontWeight.bold)),
          ),
          Expanded(child: Text(value, style: AppTheme.bodyMedium)),
        ],
      ),
    );
  }
}
