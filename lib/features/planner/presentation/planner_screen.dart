import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/data/mock_travel_repository.dart';
import '../../../app/state/travel_app_controller.dart';
import '../../../shared/widgets/frosted_card.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/trend_chart.dart';

const _plannerDestinationImages = <String, String>{
  'Kyoto': 'assets/images/destinations/kyoto_city.jpg',
  'Marrakech': 'assets/images/hotels/boutique_interior.jpg',
  'Zurich': 'assets/images/destinations/swiss_mountains.jpg',
  'Bali': 'assets/images/destinations/bali_beach.jpg',
  'Reykjavik': 'assets/images/destinations/alpine_panorama.jpg',
};

class PlannerScreen extends ConsumerWidget {
  const PlannerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final state = ref.watch(travelAppControllerProvider);
    final controller = ref.read(travelAppControllerProvider.notifier);

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 148),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('AI planner', style: theme.textTheme.displaySmall),
                const SizedBox(height: 10),
                Text(
                  'This tab combines AI trip planning, dynamic packaging, pricing intelligence, currency support, sustainable filters, and risk tools.',
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: 24),
                _PlannerIntroCard(
                  destination: state.destination,
                  budgetLabel: controller.formatMoney(state.budget),
                  tripLengthLabel: '${state.tripLength.round()} days',
                  summary: controller.tripHeadline,
                  riskLabel: controller.riskLabel,
                  riskTone: controller.riskTone(context),
                ),
                const SizedBox(height: 20),
                FrostedCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer.withValues(
                            alpha: 0.44,
                          ),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Trip brief',
                              style: theme.textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              controller.plannerSummary,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),
                      Text('Destination', style: theme.textTheme.labelLarge),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: TravelAppController.destinations
                            .map(
                              (destination) => ChoiceChip(
                                label: Text(destination),
                                selected: destination == state.destination,
                                onSelected: (_) =>
                                    controller.setDestination(destination),
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 18),
                      Text('Travel style', style: theme.textTheme.labelLarge),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: TravelAppController.travelStyles
                            .map(
                              (style) => ChoiceChip(
                                label: Text(style),
                                selected: style == state.travelStyle,
                                onSelected: (_) =>
                                    controller.setTravelStyle(style),
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 18),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final isCompact = constraints.maxWidth < 560;

                          if (isCompact) {
                            return Column(
                              children: [
                                _SliderBlock(
                                  label: 'Budget',
                                  valueLabel: controller.formatMoney(
                                    state.budget,
                                  ),
                                  slider: Slider(
                                    value: state.budget,
                                    min: 1200,
                                    max: 6200,
                                    onChanged: controller.setBudget,
                                  ),
                                ),
                                const SizedBox(height: 14),
                                _SliderBlock(
                                  label: 'Trip length',
                                  valueLabel:
                                      '${state.tripLength.round()} days',
                                  slider: Slider(
                                    value: state.tripLength,
                                    min: 3,
                                    max: 7,
                                    divisions: 4,
                                    onChanged: controller.setTripLength,
                                  ),
                                ),
                              ],
                            );
                          }

                          return Row(
                            children: [
                              Expanded(
                                child: _SliderBlock(
                                  label: 'Budget',
                                  valueLabel: controller.formatMoney(
                                    state.budget,
                                  ),
                                  slider: Slider(
                                    value: state.budget,
                                    min: 1200,
                                    max: 6200,
                                    onChanged: controller.setBudget,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: _SliderBlock(
                                  label: 'Trip length',
                                  valueLabel:
                                      '${state.tripLength.round()} days',
                                  slider: Slider(
                                    value: state.tripLength,
                                    min: 3,
                                    max: 7,
                                    divisions: 4,
                                    onChanged: controller.setTripLength,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: theme.colorScheme.outlineVariant,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primaryContainer,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.groups_rounded,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                '${state.travelers} travelers',
                                style: theme.textTheme.titleMedium,
                              ),
                            ),
                            _StepperButton(
                              icon: Icons.remove_rounded,
                              onPressed: controller.decrementTravelers,
                            ),
                            const SizedBox(width: 8),
                            _StepperButton(
                              icon: Icons.add_rounded,
                              onPressed: controller.incrementTravelers,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final useColumn = constraints.maxWidth < 620;

                          if (useColumn) {
                            return Column(
                              children: [
                                _PlannerToggleCard(
                                  title: 'Group travel mode',
                                  subtitle:
                                      'Shared approvals and payment visibility',
                                  value: state.groupMode,
                                  onChanged: controller.toggleGroupMode,
                                ),
                                const SizedBox(height: 12),
                                _PlannerToggleCard(
                                  title: 'Sustainable options',
                                  subtitle: 'Boost lower-impact inventory',
                                  value: state.sustainableOnly,
                                  onChanged: controller.toggleSustainableOnly,
                                ),
                              ],
                            );
                          }

                          return Row(
                            children: [
                              Expanded(
                                child: _PlannerToggleCard(
                                  title: 'Group travel mode',
                                  subtitle:
                                      'Shared approvals and payment visibility',
                                  value: state.groupMode,
                                  onChanged: controller.toggleGroupMode,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _PlannerToggleCard(
                                  title: 'Sustainable options',
                                  subtitle: 'Boost lower-impact inventory',
                                  value: state.sustainableOnly,
                                  onChanged: controller.toggleSustainableOnly,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: controller.generatePlan,
                          icon: const Icon(Icons.auto_awesome_rounded),
                          label: Text(
                            'Generate plan v${state.planVersion + 1}',
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Divider(color: theme.colorScheme.outlineVariant),
                      const SizedBox(height: 18),
                      Text(
                        controller.tripHeadline,
                        style: theme.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        controller.plannerSummary,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                FrostedCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader(
                        title: 'Dynamic packaging engine',
                        subtitle:
                            'Toggle components and watch the package re-price instantly.',
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _AddonChip(
                            label: 'Flights',
                            selected: state.includeFlight,
                            onSelected: controller.toggleFlight,
                          ),
                          _AddonChip(
                            label: 'Hotel',
                            selected: state.includeHotel,
                            onSelected: controller.toggleHotel,
                          ),
                          _AddonChip(
                            label: 'Guide',
                            selected: state.includeGuide,
                            onSelected: controller.toggleGuide,
                          ),
                          _AddonChip(
                            label: 'Insurance',
                            selected: state.includeInsurance,
                            onSelected: controller.toggleInsurance,
                          ),
                          _AddonChip(
                            label: 'Visa',
                            selected: state.includeVisa,
                            onSelected: controller.toggleVisa,
                          ),
                          _AddonChip(
                            label: 'Experience',
                            selected: state.includeExperience,
                            onSelected: controller.toggleExperience,
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final useColumn = constraints.maxWidth < 520;

                          if (useColumn) {
                            return Column(
                              children: [
                                _StatBox(
                                  label: 'Package total',
                                  value: controller.formatMoney(
                                    controller.totalUsd,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                _StatBox(
                                  label: 'Bundled savings',
                                  value: controller.formatMoney(
                                    controller.bundledSavingsUsd,
                                  ),
                                ),
                              ],
                            );
                          }

                          return Row(
                            children: [
                              Expanded(
                                child: _StatBox(
                                  label: 'Package total',
                                  value: controller.formatMoney(
                                    controller.totalUsd,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _StatBox(
                                  label: 'Bundled savings',
                                  value: controller.formatMoney(
                                    controller.bundledSavingsUsd,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 14),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: controller.budgetUsage,
                          minHeight: 10,
                          backgroundColor: theme.colorScheme.primaryContainer
                              .withValues(alpha: 0.4),
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Budget usage ${(controller.budgetUsage * 100).round()}%',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                FrostedCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader(
                        title: 'Predictive pricing and risk',
                        subtitle:
                            'Help travelers decide when to buy and how protected they are.',
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.fromLTRB(16, 18, 16, 10),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: theme.colorScheme.outlineVariant,
                          ),
                        ),
                        child: TrendChart(
                          points: MockTravelRepository.priceTrend,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        controller.priceRecommendation,
                        style: theme.textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 18),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final useColumn = constraints.maxWidth < 520;

                          if (useColumn) {
                            return Column(
                              children: [
                                _StatBox(
                                  label: 'Risk score',
                                  value: '${controller.riskScore} / 100',
                                  footer: controller.riskLabel,
                                ),
                                const SizedBox(height: 12),
                                const _StatBox(
                                  label: 'Pricing signal',
                                  value: 'Strong',
                                  footer: 'Confidence 76%',
                                ),
                              ],
                            );
                          }

                          return Row(
                            children: [
                              Expanded(
                                child: _StatBox(
                                  label: 'Risk score',
                                  value: '${controller.riskScore} / 100',
                                  footer: controller.riskLabel,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Expanded(
                                child: _StatBox(
                                  label: 'Pricing signal',
                                  value: 'Strong',
                                  footer: 'Confidence 76%',
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 14),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: controller.riskScore / 100,
                          minHeight: 10,
                          backgroundColor: controller
                              .riskTone(context)
                              .withValues(alpha: 0.15),
                          color: controller.riskTone(context),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Traveler safety monitoring'),
                        subtitle: const Text(
                          'Real-time disruptions, weather notices, and emergency shortcuts',
                        ),
                        value: state.safetyMonitoring,
                        onChanged: controller.toggleSafetyMonitoring,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                FrostedCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader(
                        title:
                            'Payments, recommendations, and immersive preview',
                        subtitle:
                            'Advanced modules that push conversion quality higher.',
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Checkout currency',
                        style: theme.textTheme.labelLarge,
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: ['USD', 'EUR', 'INR', 'AED']
                            .map(
                              (currency) => ChoiceChip(
                                label: Text(currency),
                                selected: currency == state.currency,
                                onSelected: (_) =>
                                    controller.setCurrency(currency),
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF003B95), Color(0xFF0A4ABF)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x1F003B95),
                              blurRadius: 20,
                              spreadRadius: -12,
                              offset: Offset(0, 14),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Virtual reality destination preview',
                              style: theme.textTheme.titleLarge?.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Launch a 360-degree walkthrough of your selected stay, transfer route, and local experience sequence.',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.white.withValues(alpha: 0.82),
                              ),
                            ),
                            const SizedBox(height: 14),
                            OutlinedButton.icon(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side: BorderSide(
                                  color: Colors.white.withValues(alpha: 0.4),
                                ),
                              ),
                              icon: const Icon(Icons.view_in_ar_rounded),
                              label: const Text('Preview destination'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text('AI highlights', style: theme.textTheme.titleMedium),
                      const SizedBox(height: 10),
                      ...controller.aiHighlights.map(
                        (highlight) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surface,
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: theme.colorScheme.outlineVariant,
                              ),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.star_rounded,
                                  size: 18,
                                  color: theme.colorScheme.tertiary,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    highlight,
                                    style: theme.textTheme.bodyMedium,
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
      ],
    );
  }
}

class _PlannerIntroCard extends StatelessWidget {
  const _PlannerIntroCard({
    required this.destination,
    required this.budgetLabel,
    required this.tripLengthLabel,
    required this.summary,
    required this.riskLabel,
    required this.riskTone,
  });

  final String destination;
  final String budgetLabel;
  final String tripLengthLabel;
  final String summary;
  final String riskLabel;
  final Color riskTone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final imagePath =
        _plannerDestinationImages[destination] ??
        'assets/images/destinations/island_sunrise.jpg';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFF002C73), Color(0xFF003B95), Color(0xFF0A4ABF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x24003B95),
            blurRadius: 28,
            spreadRadius: -12,
            offset: Offset(0, 18),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _PlannerBadge(
                label: 'AI itinerary',
                backgroundColor: Colors.white.withValues(alpha: 0.18),
              ),
              _PlannerBadge(
                label: riskLabel,
                backgroundColor: riskTone.withValues(alpha: 0.22),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            summary,
            style: theme.textTheme.displaySmall?.copyWith(
              color: Colors.white,
              fontSize: 34,
              height: 0.95,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'A guided planning surface for packaging, pricing, sustainability, and safety decisions.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: Colors.white.withValues(alpha: 0.88),
            ),
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: SizedBox(
              height: 170,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(imagePath, fit: BoxFit.cover),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF03142C).withValues(alpha: 0.08),
                          const Color(0xFF03142C).withValues(alpha: 0.18),
                          const Color(0xFF03142C).withValues(alpha: 0.78),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'AI preview',
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: const Color(0xFF0B2240),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          destination,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Visual cue for the current planner route and mood.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.white.withValues(alpha: 0.88),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _PlannerBadge(
                label: destination,
                backgroundColor: Colors.white.withValues(alpha: 0.16),
              ),
              _PlannerBadge(
                label: budgetLabel,
                backgroundColor: Colors.white.withValues(alpha: 0.16),
              ),
              _PlannerBadge(
                label: tripLengthLabel,
                backgroundColor: Colors.white.withValues(alpha: 0.16),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PlannerBadge extends StatelessWidget {
  const _PlannerBadge({required this.label, required this.backgroundColor});

  final String label;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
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

class _StepperButton extends StatelessWidget {
  const _StepperButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: theme.colorScheme.primaryContainer.withValues(alpha: 0.64),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(icon, size: 18, color: theme.colorScheme.primary),
      ),
    );
  }
}

class _PlannerToggleCard extends StatelessWidget {
  const _PlannerToggleCard({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleSmall),
                const SizedBox(height: 4),
                Text(subtitle, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Switch.adaptive(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

class _SliderBlock extends StatelessWidget {
  const _SliderBlock({
    required this.label,
    required this.valueLabel,
    required this.slider,
  });

  final String label;
  final String valueLabel;
  final Widget slider;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.labelLarge),
          const SizedBox(height: 6),
          Text(valueLabel, style: theme.textTheme.titleMedium),
          slider,
        ],
      ),
    );
  }
}

class _AddonChip extends StatelessWidget {
  const _AddonChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool> onSelected;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: onSelected,
      avatar: Icon(
        selected
            ? Icons.check_circle_rounded
            : Icons.add_circle_outline_rounded,
        size: 18,
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({required this.label, required this.value, this.footer});

  final String label;
  final String value;
  final String? footer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.labelLarge),
          const SizedBox(height: 8),
          Text(value, style: theme.textTheme.titleLarge),
          if (footer != null) ...[
            const SizedBox(height: 6),
            Text(footer!, style: theme.textTheme.bodyMedium),
          ],
        ],
      ),
    );
  }
}
