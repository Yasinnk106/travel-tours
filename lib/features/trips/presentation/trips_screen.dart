import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/data/mock_travel_repository.dart';
import '../../../app/state/travel_app_controller.dart';
import '../../../shared/widgets/frosted_card.dart';
import '../../../shared/widgets/section_header.dart';

class TripsScreen extends ConsumerWidget {
  const TripsScreen({super.key});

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
                Text('Active trips', style: theme.textTheme.displaySmall),
                const SizedBox(height: 10),
                Text(
                  'A unified post-booking workspace for itinerary management, group coordination, insurance, visa readiness, and safety monitoring.',
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: 24),
                _TripsHeroCard(
                  destination: state.destination,
                  totalLabel: controller.formatMoney(controller.totalUsd),
                  tripLengthLabel: '${state.tripLength.round()} days',
                  safetyMonitoring: state.safetyMonitoring,
                ),
                const SizedBox(height: 20),
                FrostedCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final isCompact = constraints.maxWidth < 360;
                          final priceTag = Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 11,
                            ),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primaryContainer,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              controller.formatMoney(controller.totalUsd),
                              style: theme.textTheme.titleMedium,
                            ),
                          );

                          if (isCompact) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${state.destination} active trip',
                                  style: theme.textTheme.headlineSmall,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Everything booked is stitched into one calm control surface.',
                                  style: theme.textTheme.bodyMedium,
                                ),
                                const SizedBox(height: 14),
                                priceTag,
                              ],
                            );
                          }

                          return Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${state.destination} active trip',
                                      style: theme.textTheme.headlineSmall,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Everything booked is stitched into one calm control surface.',
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              priceTag,
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 18),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _StatusPill(
                            label: state.includeInsurance
                                ? 'Insurance active'
                                : 'Insurance recommended',
                            tone: state.includeInsurance
                                ? const Color(0xFF2B7D57)
                                : const Color(0xFFD7745F),
                          ),
                          _StatusPill(
                            label: state.includeVisa
                                ? 'Visa support active'
                                : 'Visa check pending',
                            tone: state.includeVisa
                                ? const Color(0xFF003B95)
                                : const Color(0xFFD8B46A),
                          ),
                          _StatusPill(
                            label: state.safetyMonitoring
                                ? 'Live safety monitoring'
                                : 'Manual advisory mode',
                            tone: state.safetyMonitoring
                                ? const Color(0xFF5A6677)
                                : const Color(0xFFCC6F57),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final useColumn = constraints.maxWidth < 520;

                          if (useColumn) {
                            return Column(
                              children: const [
                                _TripMetricTile(
                                  label: 'Current phase',
                                  value: 'Ready to travel',
                                ),
                                SizedBox(height: 12),
                                _TripMetricTile(
                                  label: 'Coordination',
                                  value: 'Traveler approvals synced',
                                ),
                              ],
                            );
                          }

                          return const Row(
                            children: [
                              Expanded(
                                child: _TripMetricTile(
                                  label: 'Current phase',
                                  value: 'Ready to travel',
                                ),
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: _TripMetricTile(
                                  label: 'Coordination',
                                  value: 'Traveler approvals synced',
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
                const SectionHeader(
                  title: 'Itinerary timeline',
                  subtitle:
                      'Auto-generated from bookings, then refined by the traveler.',
                ),
                const SizedBox(height: 20),
                FrostedCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: controller.itinerary
                        .map(
                          (stop) => Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.surface,
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: theme.colorScheme.outlineVariant,
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    children: [
                                      Container(
                                        width: 46,
                                        height: 46,
                                        decoration: BoxDecoration(
                                          color: theme
                                              .colorScheme
                                              .primaryContainer,
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                        child: Icon(
                                          stop.icon,
                                          color: theme.colorScheme.primary,
                                        ),
                                      ),
                                      if (stop != controller.itinerary.last)
                                        Container(
                                          width: 2,
                                          height: 40,
                                          color:
                                              theme.colorScheme.outlineVariant,
                                        ),
                                    ],
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${stop.dayLabel}  ${stop.timeLabel}',
                                          style: theme.textTheme.labelLarge
                                              ?.copyWith(
                                                color:
                                                    theme.colorScheme.primary,
                                              ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          stop.title,
                                          style: theme.textTheme.titleMedium,
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          stop.subtitle,
                                          style: theme.textTheme.bodyMedium,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                const SizedBox(height: 24),
                FrostedCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader(
                        title: 'Group travel organization',
                        subtitle:
                            'Collaborative planning, approvals, and payment readiness.',
                      ),
                      const SizedBox(height: 16),
                      ...MockTravelRepository.groupMembers.map(
                        (member) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              final isCompact = constraints.maxWidth < 360;
                              final statusChip = Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.surface,
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(
                                    color: theme.colorScheme.outlineVariant,
                                  ),
                                ),
                                child: Text(
                                  member.status,
                                  style: theme.textTheme.labelLarge,
                                ),
                              );

                              return Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.surface,
                                  borderRadius: BorderRadius.circular(22),
                                  border: Border.all(
                                    color: theme.colorScheme.outlineVariant,
                                  ),
                                ),
                                child: isCompact
                                    ? Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              CircleAvatar(
                                                backgroundColor: theme
                                                    .colorScheme
                                                    .primaryContainer,
                                                foregroundColor:
                                                    theme.colorScheme.primary,
                                                child: Text(
                                                  member.name.substring(0, 1),
                                                ),
                                              ),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      member.name,
                                                      style: theme
                                                          .textTheme
                                                          .titleMedium,
                                                    ),
                                                    Text(
                                                      member.role,
                                                      style: theme
                                                          .textTheme
                                                          .bodyMedium,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 10),
                                          statusChip,
                                        ],
                                      )
                                    : Row(
                                        children: [
                                          CircleAvatar(
                                            backgroundColor: theme
                                                .colorScheme
                                                .primaryContainer,
                                            foregroundColor:
                                                theme.colorScheme.primary,
                                            child: Text(
                                              member.name.substring(0, 1),
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  member.name,
                                                  style: theme
                                                      .textTheme
                                                      .titleMedium,
                                                ),
                                                Text(
                                                  member.role,
                                                  style: theme
                                                      .textTheme
                                                      .bodyMedium,
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          statusChip,
                                        ],
                                      ),
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Group coordination mode'),
                        subtitle: const Text(
                          'Keep shared approvals and payment checkpoints on',
                        ),
                        value: state.groupMode,
                        onChanged: controller.toggleGroupMode,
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
                        title: 'Advisory and safety center',
                        subtitle:
                            'Trip-specific alerts, readiness, and support actions.',
                      ),
                      const SizedBox(height: 16),
                      ...MockTravelRepository.advisoryAlerts.map(
                        (alert) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: alert.tone.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: alert.tone.withValues(alpha: 0.14),
                              ),
                            ),
                            child: LayoutBuilder(
                              builder: (context, constraints) {
                                final isCompact = constraints.maxWidth < 360;
                                final levelLabel = Text(
                                  alert.level,
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: alert.tone,
                                  ),
                                );

                                final iconSurface = Container(
                                  width: 38,
                                  height: 38,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.6),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(alert.icon, color: alert.tone),
                                );

                                if (isCompact) {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          iconSurface,
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  alert.title,
                                                  style: theme
                                                      .textTheme
                                                      .titleMedium,
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  alert.message,
                                                  style: theme
                                                      .textTheme
                                                      .bodyMedium,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      levelLabel,
                                    ],
                                  );
                                }

                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    iconSurface,
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            alert.title,
                                            style: theme.textTheme.titleMedium,
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            alert.message,
                                            style: theme.textTheme.bodyMedium,
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    levelLabel,
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Live traveler safety monitoring'),
                        subtitle: const Text(
                          'Weather, disruption, and emergency support updates',
                        ),
                        value: state.safetyMonitoring,
                        onChanged: controller.toggleSafetyMonitoring,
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

class _TripsHeroCard extends StatelessWidget {
  const _TripsHeroCard({
    required this.destination,
    required this.totalLabel,
    required this.tripLengthLabel,
    required this.safetyMonitoring,
  });

  final String destination;
  final String totalLabel;
  final String tripLengthLabel;
  final bool safetyMonitoring;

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
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _HeroStatusChip(label: destination),
              _HeroStatusChip(label: tripLengthLabel),
              _HeroStatusChip(
                label: safetyMonitoring ? 'Safety active' : 'Manual advisory',
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Everything booked, organized, and monitored in one travel workspace.',
            style: theme.textTheme.displaySmall?.copyWith(
              color: Colors.white,
              fontSize: 34,
              height: 0.96,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Trip control stays calm when itinerary, group planning, insurance, and advisories share one premium surface.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: Colors.white.withValues(alpha: 0.88),
            ),
          ),
          const SizedBox(height: 18),
          _HeroStatusChip(label: totalLabel),
        ],
      ),
    );
  }
}

class _HeroStatusChip extends StatelessWidget {
  const _HeroStatusChip({required this.label});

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

class _TripMetricTile extends StatelessWidget {
  const _TripMetricTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.labelLarge),
          const SizedBox(height: 6),
          Text(value, style: theme.textTheme.titleMedium),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.label, required this.tone});

  final String label;
  final Color tone;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: tone.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(color: tone),
      ),
    );
  }
}
