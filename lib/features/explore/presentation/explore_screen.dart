import 'package:flutter/material.dart';

import '../../../app/data/mock_travel_repository.dart';
import '../../../app/models/travel_models.dart';
import '../../../shared/widgets/destination_detail_sheet.dart';
import '../../../shared/widgets/feature_detail_sheet.dart';
import '../../../shared/widgets/frosted_card.dart';
import '../../../shared/widgets/section_header.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final featuredOffers = MockTravelRepository.featuredOffers;
    final stayMedia = MockTravelRepository.mediaByCategory(
      ExploreMediaCategory.stay,
    );
    final activityMedia = MockTravelRepository.mediaByCategory(
      ExploreMediaCategory.activity,
    );
    final exploreShowcaseOffer = featuredOffers[1];
    final standardFeatures = MockTravelRepository.byCategory(
      FeatureCategory.standard,
    );
    final advancedFeatures = MockTravelRepository.byCategory(
      FeatureCategory.advanced,
    );

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 148),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Explore modules', style: theme.textTheme.displaySmall),
                const SizedBox(height: 10),
                Text(
                  'A visually led discovery layer for destinations, stays, experiences, and every core product capability.',
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: 22),
                FrostedCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 16,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          Icons.search_rounded,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Search destinations, stays, activities, guides, risk tools, or suppliers',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                      Icon(
                        Icons.tune_rounded,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: const [
                    _ExploreFilter(label: 'Bundles'),
                    _ExploreFilter(label: 'Hotels'),
                    _ExploreFilter(label: 'Flights'),
                    _ExploreFilter(label: 'Safety'),
                    _ExploreFilter(label: 'Sustainable'),
                  ],
                ),
                const SizedBox(height: 28),
                _ExploreShowcaseBanner(
                  offer: exploreShowcaseOffer,
                  stayPreview: stayMedia[1],
                  activityPreview: activityMedia[1],
                  onTap: () =>
                      _showDestinationDetails(context, exploreShowcaseOffer),
                ),
                const SizedBox(height: 36),
                _ExploreMediaRail(
                  title: 'Hotels and stays',
                  subtitle:
                      'Rooms, pools, and interiors surfaced as decision-ready visual inventory.',
                  cards: stayMedia,
                  onTap: (card) => _showDestinationDetails(context, card.offer),
                ),
                const SizedBox(height: 36),
                _ExploreMediaRail(
                  title: 'Experiences and activities',
                  subtitle:
                      'Adventure and cultural moments placed where travelers already browse.',
                  cards: activityMedia,
                  onTap: (card) => _showDestinationDetails(context, card.offer),
                ),
                const SizedBox(height: 36),
                const SectionHeader(
                  title: 'Standard features',
                  subtitle: 'Essential booking and trip management journeys.',
                ),
                const SizedBox(height: 20),
                ...standardFeatures.map(
                  (feature) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: FrostedCard(
                      padding: const EdgeInsets.all(20),
                      onTap: () => _showFeatureDetails(context, feature),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: feature.tone.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Icon(feature.icon, color: feature.tone),
                          ),
                          const SizedBox(width: 18),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  feature.title,
                                  style: theme.textTheme.titleLarge,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  feature.description,
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const SectionHeader(
                  title: 'Advanced features',
                  subtitle:
                      'Differentiators for conversion, retention, and ops visibility.',
                ),
                const SizedBox(height: 20),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isCompact = constraints.maxWidth < 360;

                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: advancedFeatures.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: isCompact ? 1 : 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: isCompact ? 1.5 : 0.76,
                      ),
                      itemBuilder: (context, index) {
                        final feature = advancedFeatures[index];

                        return FrostedCard(
                          onTap: () => _showFeatureDetails(context, feature),
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(feature.icon, color: feature.tone),
                              const SizedBox(height: 16),
                              Text(
                                feature.title,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.titleMedium,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                feature.subtitle,
                                maxLines: isCompact ? 2 : 4,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showFeatureDetails(BuildContext context, TravelFeature feature) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => FeatureDetailSheet(feature: feature),
    );
  }

  void _showDestinationDetails(BuildContext context, TravelOffer offer) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DestinationDetailSheet(offer: offer),
    );
  }
}

class _ExploreFilter extends StatelessWidget {
  const _ExploreFilter({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.05),
            blurRadius: 18,
            spreadRadius: -10,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Text(label, style: Theme.of(context).textTheme.labelLarge),
    );
  }
}

class _ExploreShowcaseBanner extends StatelessWidget {
  const _ExploreShowcaseBanner({
    required this.offer,
    required this.stayPreview,
    required this.activityPreview,
    required this.onTap,
  });

  final TravelOffer offer;
  final ExploreMediaCard stayPreview;
  final ExploreMediaCard activityPreview;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 760;

        return SizedBox(
          height: isCompact ? 428 : 372,
          child: Row(
            children: [
              Expanded(
                flex: isCompact ? 1 : 10,
                child: _ExploreHeroImage(
                  offer: offer,
                  isCompact: isCompact,
                  onTap: onTap,
                ),
              ),
              if (!isCompact) ...[
                const SizedBox(width: 16),
                Expanded(
                  flex: 5,
                  child: Column(
                    children: [
                      Expanded(
                        child: _ExplorePreviewCard(
                          card: stayPreview,
                          onTap: onTap,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Expanded(
                        child: _ExplorePreviewCard(
                          card: activityPreview,
                          onTap: onTap,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _ExploreHeroImage extends StatelessWidget {
  const _ExploreHeroImage({
    required this.offer,
    required this.isCompact,
    required this.onTap,
  });

  final TravelOffer offer;
  final bool isCompact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.shadow.withValues(alpha: 0.14),
                blurRadius: 30,
                spreadRadius: -12,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(offer.imagePath, fit: BoxFit.cover),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withValues(alpha: 0.08),
                        Colors.black.withValues(alpha: 0.24),
                        Colors.black.withValues(alpha: 0.6),
                        Colors.black.withValues(alpha: 0.84),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(isCompact ? 24 : 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _MediaTag(label: 'Visual discovery'),
                          _MediaTag(label: offer.location),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        offer.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.displayLarge?.copyWith(
                          color: Colors.white,
                          fontSize: isCompact ? 32 : 44,
                          height: 0.92,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        isCompact
                            ? 'Destination, stay, and activity imagery brought into one clean browse surface.'
                            : 'Destination, stay, and experience imagery brought into one premium browse surface for cleaner travel decisions.',
                        maxLines: isCompact ? 2 : 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: offer.highlights
                                  .take(isCompact ? 2 : 3)
                                  .map(
                                    (highlight) => _MediaTag(label: highlight),
                                  )
                                  .toList(),
                            ),
                          ),
                          if (!isCompact) ...[
                            const SizedBox(width: 12),
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primary,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Icon(
                                Icons.arrow_forward_rounded,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ExplorePreviewCard extends StatelessWidget {
  const _ExplorePreviewCard({required this.card, required this.onTap});

  final ExploreMediaCard card;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Ink(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: theme.colorScheme.outlineVariant),
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.shadow.withValues(alpha: 0.08),
                blurRadius: 24,
                spreadRadius: -10,
                offset: const Offset(0, 14),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(card.imagePath, fit: BoxFit.cover),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withValues(alpha: 0.04),
                              Colors.black.withValues(alpha: 0.16),
                              Colors.black.withValues(alpha: 0.62),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(18),
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: _MediaTag(label: card.eyebrow),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      card.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      card.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExploreMediaRail extends StatelessWidget {
  const _ExploreMediaRail({
    required this.title,
    required this.subtitle,
    required this.cards,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final List<ExploreMediaCard> cards;
  final ValueChanged<ExploreMediaCard> onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: title, subtitle: subtitle),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            final isCompact = constraints.maxWidth < 380;
            final cardWidth = isCompact ? constraints.maxWidth - 8 : 296.0;

            return SizedBox(
              height: isCompact ? 242 : 256,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: cards.length,
                separatorBuilder: (_, _) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  final card = cards[index];

                  return SizedBox(
                    width: cardWidth,
                    child: _ExploreMediaCardTile(
                      card: card,
                      onTap: () => onTap(card),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }
}

class _ExploreMediaCardTile extends StatelessWidget {
  const _ExploreMediaCardTile({required this.card, required this.onTap});

  final ExploreMediaCard card;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(28),
        child: Ink(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: theme.colorScheme.outlineVariant),
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.shadow.withValues(alpha: 0.08),
                blurRadius: 28,
                spreadRadius: -12,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(card.imagePath, fit: BoxFit.cover),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withValues(alpha: 0.04),
                              Colors.black.withValues(alpha: 0.14),
                              Colors.black.withValues(alpha: 0.62),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _MediaTag(label: card.eyebrow),
                            const Spacer(),
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.22),
                                ),
                              ),
                              child: Icon(
                                Icons.arrow_forward_rounded,
                                size: 18,
                                color: Colors.white.withValues(alpha: 0.92),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      card.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      card.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      card.caption,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MediaTag extends StatelessWidget {
  const _MediaTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
      ),
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.labelLarge?.copyWith(color: Colors.white),
      ),
    );
  }
}
