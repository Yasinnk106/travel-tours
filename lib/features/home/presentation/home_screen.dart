import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/data/mock_travel_repository.dart';
import '../../../app/models/travel_models.dart';
import '../../../app/state/travel_app_controller.dart';
import '../../../shared/widgets/destination_detail_sheet.dart';
import '../../../shared/widgets/feature_detail_sheet.dart';
import '../../../shared/widgets/frosted_card.dart';
import '../../../shared/widgets/section_header.dart';

const _standardFeatureImages = <String, String>{
  'package_tours': 'assets/images/destinations/island_sunrise.jpg',
  'hotels': 'assets/images/hotels/luxury_room.jpg',
  'flights': 'assets/images/destinations/paris_twilight.jpg',
  'guides': 'assets/images/activities/cultural_experience.jpg',
  'insurance': 'assets/images/hotels/boutique_interior.jpg',
  'visa': 'assets/images/destinations/kyoto_city.jpg',
  'itinerary': 'assets/images/destinations/alpine_panorama.jpg',
  'experiences': 'assets/images/activities/ocean_adventure.jpg',
  'groups': 'assets/images/destinations/bali_beach.jpg',
  'advisory': 'assets/images/destinations/swiss_mountains.jpg',
};

const _standardFeatureLabels = <String, String>{
  'package_tours': 'Packages',
  'hotels': 'Stays',
  'flights': 'Flights',
  'guides': 'Guides',
  'insurance': 'Protection',
  'visa': 'Visa',
  'itinerary': 'Planner',
  'experiences': 'Experiences',
  'groups': 'Groups',
  'advisory': 'Alerts',
};

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final state = ref.watch(travelAppControllerProvider);
    final controller = ref.read(travelAppControllerProvider.notifier);
    final standardFeatures = MockTravelRepository.byCategory(
      FeatureCategory.standard,
    );
    final advancedFeatures = MockTravelRepository.byCategory(
      FeatureCategory.advanced,
    ).take(4).toList();
    final bannerImage = MockTravelRepository.bannerImageForDestination(
      state.destination,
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
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Travel & Tours',
                            style: theme.textTheme.titleMedium?.copyWith(
                              letterSpacing: 0.9,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Compose the trip, not the tabs.',
                            style: theme.textTheme.displayMedium,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: theme.colorScheme.outlineVariant,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: theme.colorScheme.shadow.withValues(
                              alpha: 0.08,
                            ),
                            blurRadius: 20,
                            spreadRadius: -10,
                            offset: const Offset(0, 14),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.travel_explore_rounded,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _DestinationBanner(
                  imagePath: bannerImage,
                  destination: state.destination,
                  budgetLabel: controller.formatMoney(state.budget),
                  travelers: state.travelers,
                ),
                const SizedBox(height: 22),
                FrostedCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _MetaPill(
                            icon: Icons.place_rounded,
                            label: state.destination,
                          ),
                          _MetaPill(
                            icon: Icons.wallet_rounded,
                            label: controller.formatMoney(state.budget),
                          ),
                          _MetaPill(
                            icon: Icons.groups_rounded,
                            label: '${state.travelers} travelers',
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Text(
                        'A premium travel super app for flights, hotels, packages, guides, safety, and smarter revenue.',
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'The home layer surfaces high-intent journeys fast, keeps pricing transparent, and makes advanced features feel calm instead of crowded.',
                        style: theme.textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 24),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final isCompact = constraints.maxWidth < 420;

                          if (isCompact) {
                            return Column(
                              children: [
                                FilledButton.icon(
                                  onPressed: () {},
                                  icon: const Icon(Icons.auto_awesome_rounded),
                                  label: const Text('Open AI Planner'),
                                ),
                                const SizedBox(height: 12),
                                OutlinedButton.icon(
                                  onPressed: () {},
                                  icon: const Icon(Icons.view_in_ar_rounded),
                                  label: const Text('Preview in VR'),
                                ),
                              ],
                            );
                          }

                          return Row(
                            children: [
                              Expanded(
                                child: FilledButton.icon(
                                  onPressed: () {},
                                  icon: const Icon(Icons.auto_awesome_rounded),
                                  label: const Text('Open AI Planner'),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () {},
                                  icon: const Icon(Icons.view_in_ar_rounded),
                                  label: const Text('Preview in VR'),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 36),
                const SectionHeader(
                  title: 'Standard booking stack',
                  subtitle:
                      'Core flows arranged as premium, low-friction modules.',
                ),
                const SizedBox(height: 20),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isCompact = constraints.maxWidth < 320;
                    final isTight = constraints.maxWidth < 390;

                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: standardFeatures.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: isCompact ? 1 : 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        mainAxisExtent: isCompact
                            ? 230
                            : isTight
                            ? 244
                            : 258,
                      ),
                      itemBuilder: (context, index) {
                        final feature = standardFeatures[index];

                        return _StandardFeatureCard(
                          feature: feature,
                          imagePath:
                              _standardFeatureImages[feature.id] ??
                              'assets/images/destinations/island_sunrise.jpg',
                          onTap: () => _showFeatureDetails(context, feature),
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 36),
                const SectionHeader(
                  title: 'High-conversion packages',
                  subtitle:
                      'Editorial destination cards that feel premium and still sell.',
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 278,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: MockTravelRepository.featuredOffers.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 16),
                    itemBuilder: (context, index) {
                      final offer = MockTravelRepository.featuredOffers[index];

                      return SizedBox(
                        width: 308,
                        child: _DestinationOfferCard(
                          offer: offer,
                          onTap: () => _showDestinationDetails(context, offer),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 36),
                const SectionHeader(
                  title: 'Advanced lift',
                  subtitle:
                      'Differentiators that grow trust, order value, and repeat usage.',
                ),
                const SizedBox(height: 20),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isCompact = constraints.maxWidth < 320;
                    final cardWidth = isCompact
                        ? constraints.maxWidth
                        : (constraints.maxWidth - 16) / 2;

                    return Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: advancedFeatures
                          .map(
                            (feature) => SizedBox(
                              width: cardWidth,
                              child: FrostedCard(
                                onTap: () =>
                                    _showFeatureDetails(context, feature),
                                padding: const EdgeInsets.all(18),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(feature.icon, color: feature.tone),
                                    const SizedBox(height: 12),
                                    Text(
                                      feature.title,
                                      style: theme.textTheme.titleMedium,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      feature.description,
                                      maxLines: isCompact ? 3 : 4,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    );
                  },
                ),
                const SizedBox(height: 36),
                FrostedCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Market potential',
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'This product has room to win because the margin story is not just bookings. The upside comes from packaging, protection, personalization, and supplier quality.',
                        style: theme.textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: const [
                          _KpiChip(label: 'Travel AI', value: '2.1x intent'),
                          _KpiChip(label: 'Group trips', value: '+34% AOV'),
                          _KpiChip(
                            label: 'Safety layer',
                            value: '+18% retention',
                          ),
                        ],
                      ),
                    ],
                  ),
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

class _DestinationBanner extends StatelessWidget {
  const _DestinationBanner({
    required this.imagePath,
    required this.destination,
    required this.budgetLabel,
    required this.travelers,
  });

  final String imagePath;
  final String destination;
  final String budgetLabel;
  final int travelers;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 360;
        final bannerPadding = isCompact ? 24.0 : 28.0;
        final bannerDescription = isCompact
            ? 'Premium stays and experience-led selling in one calm booking surface.'
            : 'High-quality destination imagery, premium stays, and experience-led selling in one calm booking surface.';
        final bannerTags = isCompact
            ? <Widget>[
                const _ImageTag(label: 'Premium edit'),
                _ImageTag(label: '$travelers travelers'),
                _ImageTag(label: budgetLabel),
              ]
            : <Widget>[
                const _ImageTag(label: 'Premium edit'),
                _ImageTag(label: '$travelers travelers'),
                _ImageTag(label: budgetLabel),
                const _ImageTag(label: 'Gallery-first'),
              ];

        return DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.shadow.withValues(alpha: 0.14),
                blurRadius: 30,
                spreadRadius: -12,
                offset: const Offset(0, 20),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: AspectRatio(
              aspectRatio: isCompact ? 0.96 : 1.1,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(imagePath, fit: BoxFit.cover),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF06142D).withValues(alpha: 0.12),
                          const Color(0xFF06142D).withValues(alpha: 0.26),
                          const Color(0xFF06142D).withValues(alpha: 0.62),
                          const Color(0xFF06142D).withValues(alpha: 0.9),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(bannerPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _ImageTag(
                          label: isCompact ? 'Curated trip' : 'Curated getaway',
                        ),
                        const Spacer(),
                        Text(
                          destination,
                          style: theme.textTheme.displayLarge?.copyWith(
                            color: Colors.white,
                            fontSize: isCompact ? 38 : 48,
                            height: 0.92,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 360),
                          child: Text(
                            bannerDescription,
                            maxLines: isCompact ? 2 : 3,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Wrap(spacing: 10, runSpacing: 10, children: bannerTags),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _DestinationOfferCard extends StatelessWidget {
  const _DestinationOfferCard({required this.offer, required this.onTap});

  final TravelOffer offer;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        child: Ink(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: theme.colorScheme.outlineVariant),
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.shadow.withValues(alpha: 0.1),
                blurRadius: 30,
                spreadRadius: -12,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(30),
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(offer.imagePath, fit: BoxFit.cover),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withValues(alpha: 0.06),
                              Colors.black.withValues(alpha: 0.18),
                              Colors.black.withValues(alpha: 0.7),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                _ImageTag(label: offer.location),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.18),
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: Colors.white.withValues(
                                        alpha: 0.2,
                                      ),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.star_rounded,
                                        color: Color(0xFFF7DA8B),
                                        size: 16,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        offer.rating.toStringAsFixed(1),
                                        style: theme.textTheme.labelLarge
                                            ?.copyWith(color: Colors.white),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            Align(
                              alignment: Alignment.bottomLeft,
                              child: Text(
                                offer.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  color: Colors.white,
                                  fontSize: 25,
                                ),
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
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      offer.tagline,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            offer.priceLabel,
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ],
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

class _StandardFeatureCard extends StatelessWidget {
  const _StandardFeatureCard({
    required this.feature,
    required this.imagePath,
    required this.onTap,
  });

  final TravelFeature feature;
  final String imagePath;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FrostedCard(
      onTap: onTap,
      padding: const EdgeInsets.all(12),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isNarrow = constraints.maxWidth < 180;
          final imageHeight = isNarrow ? 100.0 : 116.0;
          final label = _standardFeatureLabels[feature.id] ?? 'Travel';

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: SizedBox(
                  height: imageHeight,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(imagePath, fit: BoxFit.cover),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              const Color(0xFF06142D).withValues(alpha: 0.08),
                              const Color(0xFF06142D).withValues(alpha: 0.18),
                              const Color(0xFF06142D).withValues(alpha: 0.74),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 10,
                        left: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.94),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(feature.icon, size: 14, color: feature.tone),
                              const SizedBox(width: 6),
                              Text(
                                label,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: const Color(0xFF0A1E33),
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                feature.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium?.copyWith(height: 1.08),
              ),
              const SizedBox(height: 6),
              Text(
                feature.subtitle,
                maxLines: isNarrow ? 2 : 3,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ImageTag extends StatelessWidget {
  const _ImageTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return IntrinsicWidth(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 220),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: Colors.white.withValues(alpha: 0.24)),
          ),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(
              context,
            ).textTheme.labelLarge?.copyWith(color: Colors.white),
          ),
        ),
      ),
    );
  }
}

class _KpiChip extends StatelessWidget {
  const _KpiChip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: RichText(
        text: TextSpan(
          style: theme.textTheme.labelLarge,
          children: [
            TextSpan(text: '$label  '),
            TextSpan(
              text: value,
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
