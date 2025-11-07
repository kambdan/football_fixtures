import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/config/app_router.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../fixtures/presentation/cubit/fixtures_cubit.dart';
import '../../../fixtures/presentation/cubit/fixtures_state.dart';
import '../cubit/favorites_cubit.dart';
import '../cubit/favorites_state.dart';

class CreateFavoritePage extends StatefulWidget {
  final int? preselectedFixtureId;
  
  const CreateFavoritePage({
    super.key,
    this.preselectedFixtureId,
  });

  @override
  State<CreateFavoritePage> createState() => _CreateFavoritePageState();
}

class _CreateFavoritePageState extends State<CreateFavoritePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  int? _selectedFixtureId;
  
  // Determine if coming from home (has preselected fixture) or from favorites list
  bool get _comingFromHome => widget.preselectedFixtureId != null;

  @override
  void initState() {
    super.initState();
    _selectedFixtureId = widget.preselectedFixtureId;
    
    // If we have a preselected fixture, set a default name
    if (widget.preselectedFixtureId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _setDefaultName();
      });
    }
  }

  void _setDefaultName() {
    final fixturesState = context.read<FixturesCubit>().state;
    if (fixturesState is FixturesLoaded && _selectedFixtureId != null) {
      final fixture = fixturesState.fixtures.where((f) => f.id == _selectedFixtureId).firstOrNull;
      if (fixture != null && _nameController.text.isEmpty) {
        _nameController.text = '${fixture.homeTeamName} vs ${fixture.awayTeamName}';
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Favorite'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.go(_comingFromHome ? AppRouter.fixturesList : AppRouter.favoritesList),
        ),
      ),
      body: BlocConsumer<FavoritesCubit, FavoritesState>(
        listener: (context, state) {
          if (state is FavoritesSaved) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
            context.go(_comingFromHome ? AppRouter.fixturesList : AppRouter.favoritesList);
          }
          if (state is FavoritesError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, favState) {
          if (favState is FavoritesSaving) {
            return const LoadingView(message: 'Saving favorite...');
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: EdgeInsets.all(constraints.maxWidth < 600 ? 16 : 24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                  Text(
                    'Select a Fixture',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  BlocBuilder<FixturesCubit, FixturesState>(
                    builder: (context, state) {
                      if (state is FixturesLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (state is FixturesLoaded) {
                        return DropdownButtonFormField<int>(
                          value: _selectedFixtureId,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Select Fixture',
                            border: OutlineInputBorder(),
                          ),
                          selectedItemBuilder: (BuildContext context) {
                            return state.fixtures.map<Widget>((fixture) {
                              return Container(
                                alignment: Alignment.centerLeft,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '${fixture.homeTeamName} vs ${fixture.awayTeamName}',
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      '${fixture.homeGoals ?? '-'} - ${fixture.awayGoals ?? '-'}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Theme.of(context).primaryColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList();
                          },
                          items: state.fixtures.map((fixture) {
                            return DropdownMenuItem(
                              value: fixture.id,
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(vertical: 8.0),
                                child: IntrinsicHeight(
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        flex: 3,
                                        child: Text(
                                          '${fixture.homeTeamName} vs ${fixture.awayTeamName}',
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 2,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        flex: 1,
                                        child: Text(
                                          '${fixture.homeGoals ?? '-'} - ${fixture.awayGoals ?? '-'}',
                                          textAlign: TextAlign.end,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Theme.of(context).primaryColor,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() => _selectedFixtureId = value);
                          },
                          validator: (value) {
                            if (value == null) return 'Please select a fixture';
                            return null;
                          },
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Custom Name',
                      hintText: 'Enter a custom name for this favorite',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 32),
                  constraints.maxWidth < 400
                      ? Column(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: () => context.go(_comingFromHome ? AppRouter.fixturesList : AppRouter.favoritesList),
                                child: const Text('Cancel'),
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: _saveFavorite,
                                child: const Text('Save'),
                              ),
                            ),
                          ],
                        )
                      : Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => context.go(_comingFromHome ? AppRouter.fixturesList : AppRouter.favoritesList),
                                child: const Text('Cancel'),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _saveFavorite,
                                child: const Text('Save'),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _saveFavorite() {
    if (!_formKey.currentState!.validate()) return;

    final fixturesState = context.read<FixturesCubit>().state;
    if (fixturesState is! FixturesLoaded) return;

    final fixture = fixturesState.fixtures.firstWhere(
      (f) => f.id == _selectedFixtureId,
    );

    context.read<FavoritesCubit>().saveFavorite(
          fixture: fixture,
          customName: _nameController.text.trim(),
        );
  }
}
