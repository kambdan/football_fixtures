import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/config/app_router.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../cubit/fixtures_cubit.dart';
import '../cubit/fixtures_state.dart';
import '../widgets/fixture_card.dart';

/// Fixtures list page - Main API list screen
class FixturesListPage extends StatefulWidget {
  const FixturesListPage({super.key});

  @override
  State<FixturesListPage> createState() => _FixturesListPageState();
}

class _FixturesListPageState extends State<FixturesListPage> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Widget _buildSearchChip(String label) {
    return GestureDetector(
      onTap: () {
        _searchController.text = label;
        context.read<FixturesCubit>().searchFixtures(label);
        setState(() {});
      },
      child: Chip(
        label: Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
        backgroundColor: Colors.grey.shade100,
        side: BorderSide(color: Colors.grey.shade300),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Football Fixtures'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => context.go(AppRouter.favoritesList),
            tooltip: 'My Favorites',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search by team, league, venue, or score...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              context.read<FixturesCubit>().clearSearch();
                              setState(() {});
                            },
                          )
                        : null,
                  ),
                  onChanged: (query) {
                    context.read<FixturesCubit>().searchFixtures(query);
                    setState(() {});
                  },
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    _buildSearchChip('Manchester'),
                    _buildSearchChip('2-1'),
                    _buildSearchChip('0-0'),
                    _buildSearchChip('Premier League'),
                    _buildSearchChip('3-2'),
                  ],
                ),
              ],
            ),
          ),

          // Fixtures List
          Expanded(
            child: BlocBuilder<FixturesCubit, FixturesState>(
              builder: (context, state) {
                if (state is FixturesLoading) {
                  return const LoadingView(message: 'Loading fixtures...');
                }

                if (state is FixturesError) {
                  return ErrorView(
                    message: state.message,
                    onRetry: () => context.read<FixturesCubit>().loadFixtures(),
                  );
                }

                if (state is FixturesLoaded) {
                  final fixtures = state.filteredFixtures;

                  if (fixtures.isEmpty) {
                    return EmptyView(
                      message: state.searchQuery.isEmpty
                          ? 'No fixtures available'
                          : 'No fixtures found for "${state.searchQuery}"',
                      icon: Icons.search_off,
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () => context.read<FixturesCubit>().refresh(),
                    child: ListView.builder(
                      itemCount: fixtures.length,
                      itemBuilder: (context, index) {
                        final fixture = fixtures[index];
                        return FixtureCard(
                          fixture: fixture,
                          onTap: () {
                            // Show bottom sheet to add to favorites
                            _showAddToFavoritesDialog(context, fixture);
                          },
                        );
                      },
                    ),
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showAddToFavoritesDialog(BuildContext context, fixture) {
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Add to Favorites',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text('${fixture.homeTeamName} vs ${fixture.awayTeamName}'),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(sheetContext),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(sheetContext);
                      context.go(
                        '${AppRouter.createFavorite}?fixtureId=${fixture.id}',
                      );
                    },
                    child: const Text('Add'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
