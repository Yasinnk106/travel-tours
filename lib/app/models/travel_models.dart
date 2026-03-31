import 'package:flutter/material.dart';

enum FeatureCategory { standard, advanced }

class TravelFeature {
  const TravelFeature({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.tone,
    required this.capabilities,
    required this.category,
  });

  final String id;
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final Color tone;
  final List<String> capabilities;
  final FeatureCategory category;
}

class TravelOffer {
  const TravelOffer({
    required this.destination,
    required this.title,
    required this.location,
    required this.tagline,
    required this.startingPrice,
    required this.priceLabel,
    required this.rating,
    required this.accent,
    required this.imagePath,
    required this.gallery,
    required this.highlights,
    required this.priceSummary,
    required this.inclusions,
    required this.stayOptions,
    required this.experienceAddOns,
    required this.trustBadges,
    required this.reviewSummary,
    required this.policies,
  });

  final String destination;
  final String title;
  final String location;
  final String tagline;
  final double startingPrice;
  final String priceLabel;
  final double rating;
  final List<Color> accent;
  final String imagePath;
  final List<TravelGalleryImage> gallery;
  final List<String> highlights;
  final List<TravelPriceLine> priceSummary;
  final List<String> inclusions;
  final List<TravelStayOption> stayOptions;
  final List<TravelExperienceAddon> experienceAddOns;
  final List<TravelTrustBadge> trustBadges;
  final TravelReviewSummary reviewSummary;
  final List<TravelPolicy> policies;
}

class TravelGalleryImage {
  const TravelGalleryImage({
    required this.label,
    required this.caption,
    required this.imagePath,
  });

  final String label;
  final String caption;
  final String imagePath;
}

class TravelPriceLine {
  const TravelPriceLine({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  final String label;
  final String value;
  final bool emphasized;
}

class TravelStayOption {
  const TravelStayOption({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.priceDelta,
    required this.priceDeltaLabel,
    required this.rating,
    required this.highlights,
  });

  final String id;
  final String title;
  final String subtitle;
  final String imagePath;
  final double priceDelta;
  final String priceDeltaLabel;
  final double rating;
  final List<String> highlights;
}

class TravelExperienceAddon {
  const TravelExperienceAddon({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.price,
    required this.priceLabel,
    required this.durationLabel,
    required this.ratingLabel,
  });

  final String id;
  final String title;
  final String subtitle;
  final String imagePath;
  final double price;
  final String priceLabel;
  final String durationLabel;
  final String ratingLabel;
}

class TravelTrustBadge {
  const TravelTrustBadge({
    required this.label,
    required this.detail,
    required this.icon,
    required this.tone,
  });

  final String label;
  final String detail;
  final IconData icon;
  final Color tone;
}

class TravelReviewSummary {
  const TravelReviewSummary({
    required this.scoreLabel,
    required this.reviewCountLabel,
    required this.quote,
    required this.reviewer,
  });

  final String scoreLabel;
  final String reviewCountLabel;
  final String quote;
  final String reviewer;
}

class TravelPolicy {
  const TravelPolicy({
    required this.title,
    required this.detail,
    required this.icon,
  });

  final String title;
  final String detail;
  final IconData icon;
}

enum ExploreMediaCategory { destination, stay, activity }

class ExploreMediaCard {
  const ExploreMediaCard({
    required this.category,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.caption,
    required this.imagePath,
    required this.offer,
  });

  final ExploreMediaCategory category;
  final String eyebrow;
  final String title;
  final String subtitle;
  final String caption;
  final String imagePath;
  final TravelOffer offer;
}

class ItineraryStop {
  const ItineraryStop({
    required this.dayLabel,
    required this.timeLabel,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String dayLabel;
  final String timeLabel;
  final String title;
  final String subtitle;
  final IconData icon;
}

class AdvisoryAlert {
  const AdvisoryAlert({
    required this.title,
    required this.level,
    required this.message,
    required this.icon,
    required this.tone,
  });

  final String title;
  final String level;
  final String message;
  final IconData icon;
  final Color tone;
}

class SupplierMetric {
  const SupplierMetric({
    required this.label,
    required this.value,
    required this.delta,
    required this.tone,
  });

  final String label;
  final String value;
  final String delta;
  final Color tone;
}

class MarketOpportunity {
  const MarketOpportunity({
    required this.title,
    required this.metric,
    required this.description,
  });

  final String title;
  final String metric;
  final String description;
}

class PricePoint {
  const PricePoint({required this.label, required this.value});

  final String label;
  final double value;
}

class GroupMember {
  const GroupMember({
    required this.name,
    required this.role,
    required this.status,
  });

  final String name;
  final String role;
  final String status;
}
