import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../data/mock_travel_repository.dart';
import '../models/travel_models.dart';

final travelAppControllerProvider =
    NotifierProvider<TravelAppController, TravelAppState>(
      TravelAppController.new,
    );

class TravelAppState {
  const TravelAppState({
    required this.destination,
    required this.currency,
    required this.budget,
    required this.tripLength,
    required this.travelers,
    required this.travelStyle,
    required this.includeFlight,
    required this.includeHotel,
    required this.includeGuide,
    required this.includeInsurance,
    required this.includeVisa,
    required this.includeExperience,
    required this.groupMode,
    required this.sustainableOnly,
    required this.safetyMonitoring,
    required this.planVersion,
  });

  final String destination;
  final String currency;
  final double budget;
  final double tripLength;
  final int travelers;
  final String travelStyle;
  final bool includeFlight;
  final bool includeHotel;
  final bool includeGuide;
  final bool includeInsurance;
  final bool includeVisa;
  final bool includeExperience;
  final bool groupMode;
  final bool sustainableOnly;
  final bool safetyMonitoring;
  final int planVersion;

  TravelAppState copyWith({
    String? destination,
    String? currency,
    double? budget,
    double? tripLength,
    int? travelers,
    String? travelStyle,
    bool? includeFlight,
    bool? includeHotel,
    bool? includeGuide,
    bool? includeInsurance,
    bool? includeVisa,
    bool? includeExperience,
    bool? groupMode,
    bool? sustainableOnly,
    bool? safetyMonitoring,
    int? planVersion,
  }) {
    return TravelAppState(
      destination: destination ?? this.destination,
      currency: currency ?? this.currency,
      budget: budget ?? this.budget,
      tripLength: tripLength ?? this.tripLength,
      travelers: travelers ?? this.travelers,
      travelStyle: travelStyle ?? this.travelStyle,
      includeFlight: includeFlight ?? this.includeFlight,
      includeHotel: includeHotel ?? this.includeHotel,
      includeGuide: includeGuide ?? this.includeGuide,
      includeInsurance: includeInsurance ?? this.includeInsurance,
      includeVisa: includeVisa ?? this.includeVisa,
      includeExperience: includeExperience ?? this.includeExperience,
      groupMode: groupMode ?? this.groupMode,
      sustainableOnly: sustainableOnly ?? this.sustainableOnly,
      safetyMonitoring: safetyMonitoring ?? this.safetyMonitoring,
      planVersion: planVersion ?? this.planVersion,
    );
  }
}

class TravelAppController extends Notifier<TravelAppState> {
  static const destinations = [
    'Kyoto',
    'Marrakech',
    'Zurich',
    'Bali',
    'Reykjavik',
  ];

  static const travelStyles = [
    'Slow luxury',
    'Adventure',
    'Wellness',
    'Culture',
  ];

  static const _currencyRates = {
    'USD': 1.0,
    'EUR': 0.92,
    'INR': 83.10,
    'AED': 3.67,
  };

  static const _currencySymbols = {
    'USD': '\$',
    'EUR': 'EUR ',
    'INR': 'INR ',
    'AED': 'AED ',
  };

  static const _prices = {
    'flight': 860.0,
    'hotel': 980.0,
    'guide': 220.0,
    'insurance': 110.0,
    'visa': 90.0,
    'experience': 180.0,
  };

  @override
  TravelAppState build() {
    return const TravelAppState(
      destination: 'Kyoto',
      currency: 'USD',
      budget: 3200,
      tripLength: 5,
      travelers: 2,
      travelStyle: 'Slow luxury',
      includeFlight: true,
      includeHotel: true,
      includeGuide: true,
      includeInsurance: true,
      includeVisa: false,
      includeExperience: true,
      groupMode: false,
      sustainableOnly: true,
      safetyMonitoring: true,
      planVersion: 0,
    );
  }

  void setDestination(String value) {
    state = state.copyWith(destination: value);
  }

  void setCurrency(String value) {
    state = state.copyWith(currency: value);
  }

  void setBudget(double value) {
    state = state.copyWith(budget: value);
  }

  void setTripLength(double value) {
    state = state.copyWith(tripLength: value);
  }

  void setTravelStyle(String value) {
    state = state.copyWith(travelStyle: value);
  }

  void incrementTravelers() {
    state = state.copyWith(travelers: state.travelers + 1);
  }

  void decrementTravelers() {
    state = state.copyWith(travelers: (state.travelers - 1).clamp(1, 12));
  }

  void toggleFlight(bool value) {
    state = state.copyWith(includeFlight: value);
  }

  void toggleHotel(bool value) {
    state = state.copyWith(includeHotel: value);
  }

  void toggleGuide(bool value) {
    state = state.copyWith(includeGuide: value);
  }

  void toggleInsurance(bool value) {
    state = state.copyWith(includeInsurance: value);
  }

  void toggleVisa(bool value) {
    state = state.copyWith(includeVisa: value);
  }

  void toggleExperience(bool value) {
    state = state.copyWith(includeExperience: value);
  }

  void toggleGroupMode(bool value) {
    state = state.copyWith(groupMode: value);
  }

  void toggleSustainableOnly(bool value) {
    state = state.copyWith(sustainableOnly: value);
  }

  void toggleSafetyMonitoring(bool value) {
    state = state.copyWith(safetyMonitoring: value);
  }

  void generatePlan() {
    state = state.copyWith(planVersion: state.planVersion + 1);
  }

  double get totalUsd {
    var total = 0.0;

    if (state.includeFlight) total += _prices['flight']!;
    if (state.includeHotel) total += _prices['hotel']!;
    if (state.includeGuide) total += _prices['guide']!;
    if (state.includeInsurance) total += _prices['insurance']!;
    if (state.includeVisa) total += _prices['visa']!;
    if (state.includeExperience) total += _prices['experience']!;
    if (state.groupMode) total += 140.0;

    final discount = bundledSavingsUsd;
    return (total - discount).clamp(0, double.infinity);
  }

  double get bundledSavingsUsd {
    var savings = 0.0;

    if (state.includeFlight && state.includeHotel) savings += 180.0;
    if (state.includeGuide && state.includeExperience) savings += 65.0;
    if (state.includeInsurance && state.includeVisa) savings += 35.0;
    if (state.sustainableOnly) savings += 40.0;

    return savings;
  }

  double convertUsd(double usd) {
    return usd * (_currencyRates[state.currency] ?? 1);
  }

  String formatMoney(double usd) {
    final symbol = _currencySymbols[state.currency] ?? '\$';
    final formatter = NumberFormat.currency(
      symbol: symbol,
      decimalDigits: state.currency == 'INR' ? 0 : 0,
    );
    return formatter.format(convertUsd(usd));
  }

  int get riskScore {
    var value = 42;

    if (!state.safetyMonitoring) value += 14;
    if (!state.includeInsurance) value += 12;
    if (!state.includeVisa) value += 6;
    if (state.groupMode) value -= 4;
    if (state.sustainableOnly) value -= 3;
    if (state.travelStyle == 'Adventure') value += 7;
    if (state.travelStyle == 'Slow luxury') value -= 4;

    return value.clamp(18, 88);
  }

  String get riskLabel {
    if (riskScore < 35) return 'Low';
    if (riskScore < 55) return 'Moderate';
    if (riskScore < 70) return 'Elevated';
    return 'High';
  }

  String get priceRecommendation {
    if (totalUsd < state.budget * 0.78) {
      return 'Book now. The current bundle is below your target spend and trending stable.';
    }
    if (state.travelStyle == 'Adventure') {
      return 'Watch 48 hours. Adventure inventory usually dips mid-week before the weekend climb.';
    }
    return 'Strong value window. Saving is already captured through the current package mix.';
  }

  double get budgetUsage {
    if (state.budget == 0) return 0;
    return (totalUsd / state.budget).clamp(0, 1);
  }

  String get tripHeadline {
    final prefix = switch (state.travelStyle) {
      'Adventure' => 'High-energy route',
      'Wellness' => 'Restorative escape',
      'Culture' => 'Immersive city edit',
      _ => 'Slow-luxury composition',
    };
    return '$prefix for ${state.destination}';
  }

  String get plannerSummary {
    final travelersLabel = state.travelers == 1
        ? 'solo traveler'
        : '${state.travelers} travelers';
    final groupLabel = state.groupMode ? ' with shared planning' : '';
    return '${state.travelStyle} itinerary for $travelersLabel over ${state.tripLength.round()} days$groupLabel.';
  }

  List<String> get aiHighlights {
    return [
      'AI bundles flights, hotels, guides, insurance, and experiences into a single conversion path.',
      'Predictive pricing is reading a ${MockTravelRepository.priceTrend[2].label} to ${MockTravelRepository.priceTrend[4].label} demand dip.',
      'Safety monitoring and advisory alerts are configured for active-trip delivery.',
    ];
  }

  List<ItineraryStop> get itinerary {
    final base = MockTravelRepository.itineraryTemplate;
    final result = <ItineraryStop>[];

    for (final stop in base) {
      result.add(stop);
    }

    if (state.includeVisa) {
      result.insert(
        0,
        const ItineraryStop(
          dayLabel: 'Pre-trip',
          timeLabel: '09:15',
          title: 'Visa review and document sweep',
          subtitle: 'Destination entry rules checked against traveler profile.',
          icon: Icons.article_rounded,
        ),
      );
    }

    if (state.groupMode) {
      result.insert(
        2,
        const ItineraryStop(
          dayLabel: 'Day 1',
          timeLabel: '18:30',
          title: 'Group briefing and shared logistics sync',
          subtitle:
              'Organizer view confirms rooming, payments, and safety contacts.',
          icon: Icons.groups_rounded,
        ),
      );
    }

    return result.take(state.tripLength.round().clamp(3, 7)).toList();
  }

  Color riskTone(BuildContext context) {
    if (riskScore < 35) return const Color(0xFF2B7D57);
    if (riskScore < 55) return Theme.of(context).colorScheme.tertiary;
    if (riskScore < 70) return const Color(0xFFD7745F);
    return Theme.of(context).colorScheme.error;
  }
}
