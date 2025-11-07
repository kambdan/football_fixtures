import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../../core/config/app_theme.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../domain/entities/fixture_entity.dart';

/// Widget to display a fixture card
class FixtureCard extends StatelessWidget {
  final FixtureEntity fixture;
  final VoidCallback? onTap;

  const FixtureCard({
    super.key,
    required this.fixture,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppConstants.defaultPadding,
        vertical: AppConstants.smallPadding,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // League and Date
              Row(
                children: [
                  CachedNetworkImage(
                    imageUrl: fixture.leagueLogo,
                    width: 20,
                    height: 20,
                    errorWidget: (_, __, ___) => const Icon(Icons.sports_soccer, size: 20),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      fixture.leagueName,
                      style: AppTheme.bodySmall.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    DateFormatter.formatDateShort(fixture.date),
                    style: AppTheme.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.defaultPadding),

              // Teams and Score
              Row(
                children: [
                  // Home Team
                  Expanded(
                    child: _TeamInfo(
                      logo: fixture.homeTeamLogo,
                      name: fixture.homeTeamName,
                      isHome: true,
                    ),
                  ),

                  // Score
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        if (fixture.homeGoals != null && fixture.awayGoals != null) ...[
                          Text(
                            '${fixture.homeGoals} - ${fixture.awayGoals}',
                            style: AppTheme.heading2.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            fixture.status,
                            style: AppTheme.caption.copyWith(
                              color: AppTheme.successColor,
                            ),
                          ),
                        ] else
                          Text(
                            'vs',
                            style: AppTheme.bodyLarge.copyWith(
                              color: AppTheme.textSecondaryColor,
                            ),
                          ),
                      ],
                    ),
                  ),

                  // Away Team
                  Expanded(
                    child: _TeamInfo(
                      logo: fixture.awayTeamLogo,
                      name: fixture.awayTeamName,
                      isHome: false,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppConstants.smallPadding),

              // Venue
              Row(
                children: [
                  const Icon(Icons.stadium, size: 14, color: AppTheme.textSecondaryColor),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      '${fixture.venueName}, ${fixture.venueCity}',
                      style: AppTheme.caption,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TeamInfo extends StatelessWidget {
  final String logo;
  final String name;
  final bool isHome;

  const _TeamInfo({
    required this.logo,
    required this.name,
    required this.isHome,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CachedNetworkImage(
          imageUrl: logo,
          width: 40,
          height: 40,
          errorWidget: (_, __, ___) => const Icon(Icons.sports_soccer, size: 40),
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: AppTheme.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
