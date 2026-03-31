import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../app/models/travel_models.dart';
import 'frosted_card.dart';

class DestinationDetailSheet extends StatelessWidget {
  const DestinationDetailSheet({super.key, required this.offer});

  final TravelOffer offer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FractionallySizedBox(
      heightFactor: 0.96,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              const SizedBox(height: 14),
              Center(
                child: Container(
                  width: 56,
                  height: 5,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: Stack(
                  children: [
                    SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 168),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _DestinationHero(offer: offer),
                          const SizedBox(height: 24),
                          _PriceSummaryCard(offer: offer),
                          const SizedBox(height: 20),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: offer.highlights
                                .map(
                                  (highlight) =>
                                      _HighlightChip(label: highlight),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: 32),
                          _SectionTitle(
                            title: 'Photo gallery',
                            subtitle:
                                'Swipe across destination, stay, and experience imagery.',
                          ),
                          const SizedBox(height: 16),
                          _SwipeableGallery(gallery: offer.gallery),
                          const SizedBox(height: 32),
                          _SectionTitle(
                            title: 'What is included',
                            subtitle:
                                'Clear package inclusions before you start checkout.',
                          ),
                          const SizedBox(height: 16),
                          _InclusionsCard(inclusions: offer.inclusions),
                          const SizedBox(height: 32),
                          _SectionTitle(
                            title: 'Available stays',
                            subtitle:
                                'Compare room styles and pricing before selecting in checkout.',
                          ),
                          const SizedBox(height: 16),
                          ...offer.stayOptions.map(
                            (stay) => Padding(
                              padding: const EdgeInsets.only(bottom: 14),
                              child: _StayOptionCard(stay: stay),
                            ),
                          ),
                          const SizedBox(height: 18),
                          _SectionTitle(
                            title: 'Experience add-ons',
                            subtitle:
                                'Optional extras designed to lift the trip, not clutter it.',
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            height: 264,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: offer.experienceAddOns.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(width: 14),
                              itemBuilder: (context, index) => SizedBox(
                                width: 256,
                                child: _ExperienceAddonCard(
                                  addon: offer.experienceAddOns[index],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),
                          _SectionTitle(
                            title: 'Trust, reviews, and policies',
                            subtitle:
                                'A conversion-focused confidence layer before payment.',
                          ),
                          const SizedBox(height: 16),
                          _TrustSection(offer: offer),
                        ],
                      ),
                    ),
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 0,
                      child: _StickyActionBar(
                        offer: offer,
                        onBookNow: () => showModalBottomSheet<void>(
                          context: context,
                          isScrollControlled: true,
                          useSafeArea: true,
                          backgroundColor: Colors.transparent,
                          builder: (_) => _BookingCheckoutSheet(offer: offer),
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
    );
  }
}

class _DestinationHero extends StatelessWidget {
  const _DestinationHero({required this.offer});

  final TravelOffer offer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: AspectRatio(
        aspectRatio: 0.98,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(offer.imagePath, fit: BoxFit.cover),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withValues(alpha: 0.04),
                    Colors.black.withValues(alpha: 0.18),
                    Colors.black.withValues(alpha: 0.42),
                    Colors.black.withValues(alpha: 0.82),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _GlassTag(label: offer.destination),
                      const Spacer(),
                      _GlassTag(
                        icon: Icons.star_rounded,
                        label: offer.rating.toStringAsFixed(1),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    offer.title,
                    style: theme.textTheme.displaySmall?.copyWith(
                      color: Colors.white,
                      fontSize: 34,
                      height: 0.92,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    offer.tagline,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.white.withValues(alpha: 0.92),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _GlassTag(label: offer.location),
                      _GlassTag(label: 'Swipe gallery'),
                      _GlassTag(label: 'Secure checkout'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PriceSummaryCard extends StatelessWidget {
  const _PriceSummaryCard({required this.offer});

  final TravelOffer offer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FrostedCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Price summary', style: theme.textTheme.titleLarge),
          const SizedBox(height: 6),
          Text(
            'Starting package price with bundled value already applied.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: LinearGradient(
                colors: offer.accent,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'From',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: Colors.white.withValues(alpha: 0.84),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  offer.priceLabel.replaceFirst('From ', ''),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Includes stay, routing support, and curated extras chosen for ${offer.destination}.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.88),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          ...offer.priceSummary.map(
            (line) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      line.label,
                      style: line.emphasized
                          ? theme.textTheme.labelLarge?.copyWith(
                              color: theme.colorScheme.primary,
                            )
                          : theme.textTheme.bodyMedium,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    line.value,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: line.emphasized
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SwipeableGallery extends StatefulWidget {
  const _SwipeableGallery({required this.gallery});

  final List<TravelGalleryImage> gallery;

  @override
  State<_SwipeableGallery> createState() => _SwipeableGalleryState();
}

class _SwipeableGalleryState extends State<_SwipeableGallery> {
  late final PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        SizedBox(
          height: 320,
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.gallery.length,
            onPageChanged: (value) {
              setState(() => _currentIndex = value);
            },
            itemBuilder: (context, index) =>
                _GalleryPage(image: widget.gallery[index]),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.gallery.length,
            (index) => GestureDetector(
              onTap: () => _pageController.animateToPage(
                index,
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutCubic,
              ),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: _currentIndex == index ? 28 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _currentIndex == index
                      ? theme.colorScheme.primary
                      : theme.colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: List.generate(widget.gallery.length, (index) {
            final image = widget.gallery[index];
            final selected = index == _currentIndex;

            return GestureDetector(
              onTap: () => _pageController.animateToPage(
                index,
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutCubic,
              ),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: selected
                      ? theme.colorScheme.primaryContainer
                      : theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: selected
                        ? theme.colorScheme.primary.withValues(alpha: 0.16)
                        : theme.colorScheme.outlineVariant,
                  ),
                ),
                child: Text(
                  image.label,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: selected
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _GalleryPage extends StatelessWidget {
  const _GalleryPage({required this.image});

  final TravelGalleryImage image;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 24,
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
            Image.asset(image.imagePath, fit: BoxFit.cover),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withValues(alpha: 0.04),
                    Colors.black.withValues(alpha: 0.14),
                    Colors.black.withValues(alpha: 0.72),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _GlassTag(label: image.label),
                  const Spacer(),
                  Text(
                    image.label,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    image.caption,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InclusionsCard extends StatelessWidget {
  const _InclusionsCard({required this.inclusions});

  final List<String> inclusions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FrostedCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        children: inclusions
            .map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primaryContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.check_rounded,
                        size: 16,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(item, style: theme.textTheme.bodyLarge),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _StayOptionCard extends StatelessWidget {
  const _StayOptionCard({required this.stay});

  final TravelStayOption stay;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FrostedCard(
      padding: const EdgeInsets.all(14),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stack = constraints.maxWidth < 360;
          final image = ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Image.asset(
              stay.imagePath,
              fit: BoxFit.cover,
              width: stack ? double.infinity : 120,
              height: stack ? 150 : 120,
            ),
          );

          final content = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(stay.title, style: theme.textTheme.titleMedium),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      stay.priceDeltaLabel,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(stay.subtitle, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: stay.highlights
                    .map((item) => _MiniMetaChip(label: item))
                    .toList(),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(
                    Icons.star_rounded,
                    size: 18,
                    color: theme.colorScheme.tertiary,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    stay.rating.toStringAsFixed(1),
                    style: theme.textTheme.labelLarge,
                  ),
                ],
              ),
            ],
          );

          if (stack) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [image, const SizedBox(height: 14), content],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              image,
              const SizedBox(width: 14),
              Expanded(child: content),
            ],
          );
        },
      ),
    );
  }
}

class _ExperienceAddonCard extends StatelessWidget {
  const _ExperienceAddonCard({required this.addon});

  final TravelExperienceAddon addon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FrostedCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: SizedBox(
              height: 112,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(addon.imagePath, fit: BoxFit.cover),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withValues(alpha: 0.02),
                          Colors.black.withValues(alpha: 0.16),
                          Colors.black.withValues(alpha: 0.66),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: _GlassTag(label: addon.durationLabel),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  addon.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  addon.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium,
                ),
                const Spacer(),
                Row(
                  children: [
                    Text(
                      addon.priceLabel,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.star_rounded,
                      size: 16,
                      color: theme.colorScheme.tertiary,
                    ),
                    const SizedBox(width: 4),
                    Text(addon.ratingLabel, style: theme.textTheme.labelLarge),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TrustSection extends StatelessWidget {
  const _TrustSection({required this.offer});

  final TravelOffer offer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: offer.trustBadges
              .map(
                (badge) => SizedBox(
                  width: 164,
                  child: FrostedCard(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: badge.tone.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(badge.icon, color: badge.tone, size: 20),
                        ),
                        const SizedBox(height: 12),
                        Text(badge.label, style: theme.textTheme.titleSmall),
                        const SizedBox(height: 6),
                        Text(badge.detail, style: theme.textTheme.bodyMedium),
                      ],
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),
        FrostedCard(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text('Reviews', style: theme.textTheme.titleLarge),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      offer.reviewSummary.scoreLabel,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                offer.reviewSummary.reviewCountLabel,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 14),
              Text(
                '"${offer.reviewSummary.quote}"',
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 8),
              Text(
                offer.reviewSummary.reviewer,
                style: theme.textTheme.labelLarge,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        FrostedCard(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Policies', style: theme.textTheme.titleLarge),
              const SizedBox(height: 14),
              ...offer.policies.map(
                (policy) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          policy.icon,
                          size: 18,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              policy.title,
                              style: theme.textTheme.titleSmall,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              policy.detail,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StickyActionBar extends StatelessWidget {
  const _StickyActionBar({required this.offer, required this.onBookNow});

  final TravelOffer offer;
  final VoidCallback onBookNow;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.98),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: theme.colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 24,
            spreadRadius: -10,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Book now',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    offer.priceLabel,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Swipe, compare, and check out in three short steps.',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            FilledButton.icon(
              key: const ValueKey('destinationBookNowButton'),
              onPressed: onBookNow,
              icon: const Icon(Icons.credit_card_rounded),
              label: const Text('Book now'),
            ),
          ],
        ),
      ),
    );
  }
}

class _BookingCheckoutSheet extends StatefulWidget {
  const _BookingCheckoutSheet({required this.offer});

  final TravelOffer offer;

  @override
  State<_BookingCheckoutSheet> createState() => _BookingCheckoutSheetState();
}

class _BookingCheckoutSheetState extends State<_BookingCheckoutSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _notesController;
  late TravelStayOption _selectedStay;
  final Set<String> _selectedAddons = <String>{};
  int _stepIndex = 0;

  static const _steps = [
    ('Traveler details', 'Contact details and lead preference'),
    ('Stay and add-ons', 'Choose your room and optional extras'),
    ('Review and confirm', 'Final trip summary before checkout'),
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: 'Alex Morgan');
    _emailController = TextEditingController(text: 'alex@travelandtours.com');
    _notesController = TextEditingController(
      text: 'Prefer a quiet room and flexible arrival support.',
    );
    _selectedStay = widget.offer.stayOptions.first;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  double get _selectedExtrasTotal {
    return widget.offer.experienceAddOns
        .where((addon) => _selectedAddons.contains(addon.id))
        .fold<double>(0, (sum, addon) => sum + addon.price);
  }

  double get _total {
    return widget.offer.startingPrice +
        _selectedStay.priceDelta +
        _selectedExtrasTotal;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentStep = _steps[_stepIndex];

    return FractionallySizedBox(
      heightFactor: 0.92,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              const SizedBox(height: 14),
              Center(
                child: Container(
                  width: 56,
                  height: 5,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: Stack(
                  children: [
                    SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 130),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Checkout', style: theme.textTheme.displaySmall),
                          const SizedBox(height: 8),
                          Text(
                            widget.offer.title,
                            style: theme.textTheme.bodyLarge,
                          ),
                          const SizedBox(height: 20),
                          _CheckoutProgress(
                            stepIndex: _stepIndex,
                            labels: _steps.map((step) => step.$1).toList(),
                          ),
                          const SizedBox(height: 22),
                          FrostedCard(
                            padding: const EdgeInsets.all(22),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  currentStep.$1,
                                  style: theme.textTheme.titleLarge,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  currentStep.$2,
                                  style: theme.textTheme.bodyMedium,
                                ),
                                const SizedBox(height: 20),
                                if (_stepIndex == 0) ...[
                                  TextField(
                                    controller: _nameController,
                                    decoration: const InputDecoration(
                                      labelText: 'Full name',
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  TextField(
                                    controller: _emailController,
                                    decoration: const InputDecoration(
                                      labelText: 'Email address',
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  TextField(
                                    controller: _notesController,
                                    maxLines: 3,
                                    decoration: const InputDecoration(
                                      labelText: 'Trip notes',
                                    ),
                                  ),
                                ] else if (_stepIndex == 1) ...[
                                  Text(
                                    'Choose stay',
                                    style: theme.textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 12),
                                  ...widget.offer.stayOptions.map(
                                    (stay) => Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 12,
                                      ),
                                      child: _SelectableStayCard(
                                        stay: stay,
                                        selected: stay.id == _selectedStay.id,
                                        onTap: () {
                                          setState(() => _selectedStay = stay);
                                        },
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    'Add-ons',
                                    style: theme.textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 12),
                                  ...widget.offer.experienceAddOns.map(
                                    (addon) => Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 12,
                                      ),
                                      child: _SelectableAddonCard(
                                        addon: addon,
                                        selected: _selectedAddons.contains(
                                          addon.id,
                                        ),
                                        onChanged: (value) {
                                          setState(() {
                                            if (value) {
                                              _selectedAddons.add(addon.id);
                                            } else {
                                              _selectedAddons.remove(addon.id);
                                            }
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                ] else ...[
                                  _CheckoutSummaryCard(
                                    offer: widget.offer,
                                    stay: _selectedStay,
                                    selectedAddons: widget
                                        .offer
                                        .experienceAddOns
                                        .where(
                                          (addon) => _selectedAddons.contains(
                                            addon.id,
                                          ),
                                        )
                                        .toList(),
                                    total: _total,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 0,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.98),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: theme.colorScheme.outlineVariant,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: theme.colorScheme.shadow.withValues(
                                alpha: 0.1,
                              ),
                              blurRadius: 20,
                              spreadRadius: -10,
                              offset: const Offset(0, 14),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Estimated total',
                                      style: theme.textTheme.labelLarge,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _formatUsd(_total),
                                      style: theme.textTheme.titleLarge
                                          ?.copyWith(
                                            color: theme.colorScheme.primary,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              if (_stepIndex > 0) ...[
                                OutlinedButton(
                                  onPressed: () {
                                    setState(() => _stepIndex -= 1);
                                  },
                                  child: const Text('Back'),
                                ),
                                const SizedBox(width: 10),
                              ],
                              FilledButton(
                                onPressed: () {
                                  if (_stepIndex < _steps.length - 1) {
                                    setState(() => _stepIndex += 1);
                                    return;
                                  }

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Booking request created for ${widget.offer.destination}.',
                                      ),
                                    ),
                                  );
                                  Navigator.of(context).pop();
                                },
                                child: Text(
                                  _stepIndex == _steps.length - 1
                                      ? 'Confirm booking'
                                      : 'Continue',
                                ),
                              ),
                            ],
                          ),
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
    );
  }
}

class _CheckoutProgress extends StatelessWidget {
  const _CheckoutProgress({required this.stepIndex, required this.labels});

  final int stepIndex;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: List.generate(labels.length, (index) {
        final isActive = index == stepIndex;
        final isComplete = index < stepIndex;

        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: index == labels.length - 1 ? 0 : 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: isComplete || isActive
                        ? theme.colorScheme.primary
                        : theme.colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  labels[index],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: isActive || isComplete
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class _SelectableStayCard extends StatelessWidget {
  const _SelectableStayCard({
    required this.stay,
    required this.selected,
    required this.onTap,
  });

  final TravelStayOption stay;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected
              ? theme.colorScheme.primaryContainer.withValues(alpha: 0.55)
              : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected
                ? theme.colorScheme.primary
                : theme.colorScheme.outlineVariant,
          ),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                stay.imagePath,
                width: 84,
                height: 84,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(stay.title, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    stay.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    stay.priceDeltaLabel,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              selected
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: selected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}

class _SelectableAddonCard extends StatelessWidget {
  const _SelectableAddonCard({
    required this.addon,
    required this.selected,
    required this.onChanged,
  });

  final TravelExperienceAddon addon;
  final bool selected;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.asset(
              addon.imagePath,
              width: 84,
              height: 84,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(addon.title, style: theme.textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(
                  addon.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      addon.priceLabel,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      addon.durationLabel,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Switch.adaptive(value: selected, onChanged: onChanged),
        ],
      ),
    );
  }
}

class _CheckoutSummaryCard extends StatelessWidget {
  const _CheckoutSummaryCard({
    required this.offer,
    required this.stay,
    required this.selectedAddons,
    required this.total,
  });

  final TravelOffer offer;
  final TravelStayOption stay;
  final List<TravelExperienceAddon> selectedAddons;
  final double total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: theme.colorScheme.primaryContainer.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(offer.title, style: theme.textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(
                'Selected stay: ${stay.title}',
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text('Selected extras', style: theme.textTheme.titleMedium),
        const SizedBox(height: 10),
        if (selectedAddons.isEmpty)
          Text(
            'No add-ons selected. You can still add them later with support.',
            style: theme.textTheme.bodyMedium,
          )
        else
          ...selectedAddons.map(
            (addon) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(addon.title, style: theme.textTheme.bodyLarge),
                  ),
                  Text(
                    addon.priceLabel,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 18),
        Divider(color: theme.colorScheme.outlineVariant),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: Text(
                'Estimated total',
                style: theme.textTheme.titleMedium,
              ),
            ),
            Text(
              _formatUsd(total),
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'Confirmation is immediate on supported inventory, with policies surfaced before payment capture.',
          style: theme.textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.titleLarge),
        const SizedBox(height: 6),
        Text(subtitle, style: theme.textTheme.bodyMedium),
      ],
    );
  }
}

class _GlassTag extends StatelessWidget {
  const _GlassTag({required this.label, this.icon});

  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withValues(alpha: 0.24)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16, color: const Color(0xFFF8DD8D)),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _HighlightChip extends StatelessWidget {
  const _HighlightChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: theme.textTheme.labelLarge),
    );
  }
}

class _MiniMetaChip extends StatelessWidget {
  const _MiniMetaChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

String _formatUsd(double value) {
  return NumberFormat.currency(symbol: '\$', decimalDigits: 0).format(value);
}
