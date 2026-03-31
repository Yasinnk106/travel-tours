import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/data/mock_travel_repository.dart';
import '../../../app/state/travel_app_controller.dart';
import '../../../shared/widgets/frosted_card.dart';
import '../../../shared/widgets/section_header.dart';
import '../../auth/application/auth_controller.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    const logoutTone = Color(0xFFA45B43);
    final state = ref.watch(travelAppControllerProvider);
    final controller = ref.read(travelAppControllerProvider.notifier);
    final authState = ref.watch(authControllerProvider);
    final authController = ref.read(authControllerProvider.notifier);

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 148),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Profile and ops', style: theme.textTheme.displaySmall),
                const SizedBox(height: 10),
                Text(
                  'Traveler preferences, payments, supplier health, and market opportunity can live in one premium control layer without looking enterprise-heavy.',
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: 24),
                _ProfileHeroCard(
                  travelerName: authState.displayName ?? 'Traveler',
                  email: authState.email ?? 'Signed in traveler session',
                  travelStyle: state.travelStyle,
                  currency: state.currency,
                  sustainableOnly: state.sustainableOnly,
                ),
                const SizedBox(height: 20),
                FrostedCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final isCompact = constraints.maxWidth < 420;
                          final avatar = Container(
                            width: 66,
                            height: 66,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              gradient: const LinearGradient(
                                colors: [Color(0xFF003B95), Color(0xFF0A4ABF)],
                              ),
                            ),
                            child: const Icon(
                              Icons.person_rounded,
                              color: Colors.white,
                            ),
                          );

                          final identity = Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  authState.displayName ?? 'Traveler',
                                  style: theme.textTheme.headlineSmall,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  authState.email ??
                                      'Signed in traveler session',
                                  style: theme.textTheme.labelLarge,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Prefers ${state.travelStyle.toLowerCase()} trips, ${state.sustainableOnly ? 'sustainable-first' : 'mixed'} inventory, and ${state.currency} checkout.',
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          );

                          if (isCompact) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    avatar,
                                    const SizedBox(width: 16),
                                    identity,
                                  ],
                                ),
                              ],
                            );
                          }

                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              avatar,
                              const SizedBox(width: 16),
                              identity,
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 18),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _PreferenceToken(label: state.travelStyle),
                          _PreferenceToken(
                            label: state.sustainableOnly
                                ? 'Sustainable ranking on'
                                : 'Sustainable ranking off',
                          ),
                          _PreferenceToken(label: '${state.currency} checkout'),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          key: const ValueKey('profileLogoutButton'),
                          onPressed: authController.signOut,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: logoutTone,
                            side: BorderSide(
                              color: logoutTone.withValues(alpha: 0.34),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          icon: const Icon(Icons.logout_rounded),
                          label: const Text('Logout'),
                        ),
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
                        title: 'Wallet and payment readiness',
                        subtitle:
                            'Multi-currency support surfaced as a traveler trust feature.',
                      ),
                      const SizedBox(height: 18),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final useColumn = constraints.maxWidth < 520;

                          if (useColumn) {
                            return Column(
                              children: [
                                _MetricPanel(
                                  label: 'Primary currency',
                                  value: state.currency,
                                ),
                                const SizedBox(height: 12),
                                _MetricPanel(
                                  label: 'Current trip total',
                                  value: controller.formatMoney(
                                    controller.totalUsd,
                                  ),
                                ),
                              ],
                            );
                          }

                          return Row(
                            children: [
                              Expanded(
                                child: _MetricPanel(
                                  label: 'Primary currency',
                                  value: state.currency,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _MetricPanel(
                                  label: 'Current trip total',
                                  value: controller.formatMoney(
                                    controller.totalUsd,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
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
                        title: 'Supplier management system',
                        subtitle:
                            'Operational metrics that matter for supply quality and margin.',
                      ),
                      const SizedBox(height: 18),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final useSingleColumn = constraints.maxWidth < 300;
                          final compactGrid = constraints.maxWidth < 430;

                          return GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount:
                                MockTravelRepository.supplierMetrics.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: useSingleColumn ? 1 : 2,
                                  mainAxisSpacing: 12,
                                  crossAxisSpacing: 12,
                                  mainAxisExtent: compactGrid ? 164 : 144,
                                ),
                            itemBuilder: (context, index) {
                              final metric =
                                  MockTravelRepository.supplierMetrics[index];

                              return Container(
                                padding: const EdgeInsets.all(18),
                                decoration: BoxDecoration(
                                  color: metric.tone.withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    color: metric.tone.withValues(alpha: 0.12),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      metric.label,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.labelLarge,
                                    ),
                                    const Spacer(),
                                    Text(
                                      metric.value,
                                      style: theme.textTheme.headlineSmall,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      metric.delta,
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(color: metric.tone),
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
                const SizedBox(height: 24),
                FrostedCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader(
                        title: 'Personalization and sustainability',
                        subtitle:
                            'Preference state translated into commercial ranking logic.',
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _PreferenceToken(label: state.travelStyle),
                          _PreferenceToken(
                            label: state.sustainableOnly
                                ? 'Sustainable ranking on'
                                : 'Sustainable ranking off',
                          ),
                          _PreferenceToken(
                            label: state.safetyMonitoring
                                ? 'Safety monitoring active'
                                : 'Safety monitoring off',
                          ),
                          _PreferenceToken(
                            label: state.groupMode
                                ? 'Group workflows enabled'
                                : 'Solo workflow',
                          ),
                        ],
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
                        title: 'Market potential',
                        subtitle:
                            'Why this product can grow beyond basic booking utility.',
                      ),
                      const SizedBox(height: 16),
                      ...MockTravelRepository.marketOpportunities.map(
                        (opportunity) => Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surface,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: theme.colorScheme.outlineVariant,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                LayoutBuilder(
                                  builder: (context, constraints) {
                                    final metricChip = Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color:
                                            theme.colorScheme.primaryContainer,
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                      ),
                                      child: Text(
                                        opportunity.metric,
                                        style: theme.textTheme.labelLarge
                                            ?.copyWith(
                                              color: theme.colorScheme.primary,
                                            ),
                                      ),
                                    );

                                    if (constraints.maxWidth < 320) {
                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            opportunity.title,
                                            style: theme.textTheme.titleMedium,
                                          ),
                                          const SizedBox(height: 10),
                                          metricChip,
                                        ],
                                      );
                                    }

                                    return Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            opportunity.title,
                                            style: theme.textTheme.titleMedium,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Flexible(child: metricChip),
                                      ],
                                    );
                                  },
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  opportunity.description,
                                  style: theme.textTheme.bodyMedium,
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

class _ProfileHeroCard extends StatelessWidget {
  const _ProfileHeroCard({
    required this.travelerName,
    required this.email,
    required this.travelStyle,
    required this.currency,
    required this.sustainableOnly,
  });

  final String travelerName;
  final String email;
  final String travelStyle;
  final String currency;
  final bool sustainableOnly;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
            color: Color(0x22003B95),
            blurRadius: 26,
            spreadRadius: -12,
            offset: Offset(0, 18),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _HeroBadge(label: 'Premium traveler profile'),
          const SizedBox(height: 18),
          Text(
            travelerName,
            style: theme.textTheme.displaySmall?.copyWith(
              color: Colors.white,
              fontSize: 34,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            email,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: Colors.white.withValues(alpha: 0.86),
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _HeroBadge(label: travelStyle),
              _HeroBadge(label: '$currency checkout'),
              _HeroBadge(
                label: sustainableOnly
                    ? 'Sustainable-first'
                    : 'Mixed inventory',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroBadge extends StatelessWidget {
  const _HeroBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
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

class _MetricPanel extends StatelessWidget {
  const _MetricPanel({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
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
          const SizedBox(height: 10),
          Text(value, style: theme.textTheme.titleLarge),
        ],
      ),
    );
  }
}

class _PreferenceToken extends StatelessWidget {
  const _PreferenceToken({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: theme.textTheme.labelLarge),
    );
  }
}
