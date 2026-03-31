import 'package:flutter/material.dart';

import '../models/travel_models.dart';

class MockTravelRepository {
  static const allFeatures = <TravelFeature>[
    TravelFeature(
      id: 'package_tours',
      title: 'Package Tour Booking',
      subtitle: 'Curated bundles with premium margins.',
      description:
          'Bundle stays, transport, guides, and experiences in one conversion-focused purchase flow.',
      icon: Icons.luggage_rounded,
      tone: Color(0xFF1B5A7A),
      category: FeatureCategory.standard,
      capabilities: [
        'Destination-led discovery with themed collections',
        'Transparent inclusions, exclusions, and cancellation rules',
        'Instant booking and request-to-book pathways',
      ],
    ),
    TravelFeature(
      id: 'hotels',
      title: 'Hotel Reservation',
      subtitle: 'Premium inventory with amenity-rich comparison.',
      description:
          'Search and compare accommodation by design, amenities, flexibility, and sustainability.',
      icon: Icons.hotel_rounded,
      tone: Color(0xFF3A7D67),
      category: FeatureCategory.standard,
      capabilities: [
        'Room, guest, and board selection',
        'Comparison mode for rates and amenities',
        'Map, gallery, and cancellation clarity',
      ],
    ),
    TravelFeature(
      id: 'flights',
      title: 'Flight Booking',
      subtitle: 'Fast fares with policy-grade visibility.',
      description:
          'Book one-way, round-trip, and multi-city itineraries with baggage and fare logic surfaced early.',
      icon: Icons.flight_takeoff_rounded,
      tone: Color(0xFF355C9A),
      category: FeatureCategory.standard,
      capabilities: [
        'Fare families and baggage breakdown',
        'Stop, duration, airline, and seat filters',
        'Traveler details and add-on capture',
      ],
    ),
    TravelFeature(
      id: 'guides',
      title: 'Tour Guide Hiring',
      subtitle: 'Local experts with language and specialty filters.',
      description:
          'Match travelers with destination guides based on expertise, language, reviews, and availability.',
      icon: Icons.badge_rounded,
      tone: Color(0xFF88613B),
      category: FeatureCategory.standard,
      capabilities: [
        'Instant hire and quote request models',
        'Guide profiles with ratings and certifications',
        'Availability and price before confirmation',
      ],
    ),
    TravelFeature(
      id: 'insurance',
      title: 'Travel Insurance',
      subtitle: 'Protection embedded in the conversion funnel.',
      description:
          'Attach trip coverage during checkout or post-booking with summary-level clarity.',
      icon: Icons.shield_rounded,
      tone: Color(0xFF915973),
      category: FeatureCategory.standard,
      capabilities: [
        'Plan comparison with coverage callouts',
        'Checkout attachment without flow reset',
        'Claims and assistance handoff',
      ],
    ),
    TravelFeature(
      id: 'visa',
      title: 'Visa Assistance',
      subtitle: 'Requirement intelligence and request tracking.',
      description:
          'Surface visa requirements by nationality and destination, then manage support requests in-app.',
      icon: Icons.article_rounded,
      tone: Color(0xFFB26B4B),
      category: FeatureCategory.standard,
      capabilities: [
        'Document checklists and status tracking',
        'Eligibility visibility from trip detail pages',
        'Support request submission and updates',
      ],
    ),
    TravelFeature(
      id: 'itinerary',
      title: 'Itinerary Planning',
      subtitle: 'Auto-generated trips with clean editing controls.',
      description:
          'Merge every confirmed booking into a timeline that travelers can reorder, share, and export.',
      icon: Icons.event_note_rounded,
      tone: Color(0xFF527A89),
      category: FeatureCategory.standard,
      capabilities: [
        'Auto-created timeline for booked items',
        'Manual additions and drag ordering',
        'Share and calendar export support',
      ],
    ),
    TravelFeature(
      id: 'experiences',
      title: 'Local Experience Booking',
      subtitle: 'Attachable add-ons with strong upsell mechanics.',
      description:
          'Offer food, culture, adventure, and wellness activities within the trip flow.',
      icon: Icons.kayaking_rounded,
      tone: Color(0xFF2E8A8A),
      category: FeatureCategory.standard,
      capabilities: [
        'Slot and date-based activity booking',
        'Attach to an existing trip in one tap',
        'Restrictions, duration, and availability visibility',
      ],
    ),
    TravelFeature(
      id: 'groups',
      title: 'Group Travel Organization',
      subtitle: 'Collaborative planning that keeps organizers in control.',
      description:
          'Create shared spaces where travelers review options, vote, split spend, and track readiness.',
      icon: Icons.groups_rounded,
      tone: Color(0xFF5C6E91),
      category: FeatureCategory.standard,
      capabilities: [
        'Invite by link and manage roles',
        'Shared itinerary and spend snapshots',
        'Polling and approval flows',
      ],
    ),
    TravelFeature(
      id: 'advisory',
      title: 'Travel Advisory',
      subtitle: 'Destination intelligence before and during travel.',
      description:
          'Combine weather, health, safety, and local regulation signals into a traveler-facing alert center.',
      icon: Icons.campaign_rounded,
      tone: Color(0xFFCC6F57),
      category: FeatureCategory.standard,
      capabilities: [
        'Pre-booking and pre-departure notices',
        'Trip-specific alert center',
        'High-risk treatment in notifications and UI',
      ],
    ),
    TravelFeature(
      id: 'ai',
      title: 'AI-Powered Trip Planning',
      subtitle: 'Compose personalized trips from a single prompt.',
      description:
          'Generate bookable trip structures using destination, budget, style, group size, and safety preferences.',
      icon: Icons.auto_awesome_rounded,
      tone: Color(0xFF0F5F73),
      category: FeatureCategory.advanced,
      capabilities: [
        'Conversational trip creation',
        'Editable itinerary fragments',
        'Conversion to bookable bundles',
      ],
    ),
    TravelFeature(
      id: 'vr',
      title: 'Virtual Reality Preview',
      subtitle: 'Immersive property and destination previews.',
      description:
          'Use phone-first 360 experiences to reduce hesitation around destination and hotel selection.',
      icon: Icons.view_in_ar_rounded,
      tone: Color(0xFF4362A6),
      category: FeatureCategory.advanced,
      capabilities: [
        '360-degree preview galleries',
        'Hotel and activity entry points',
        'Representative versus exact media labeling',
      ],
    ),
    TravelFeature(
      id: 'dynamic_packaging',
      title: 'Dynamic Packaging Engine',
      subtitle: 'Real-time savings across multiple travel products.',
      description:
          'Recalculate package pricing as users add or remove flights, hotels, guides, insurance, and experiences.',
      icon: Icons.widgets_rounded,
      tone: Color(0xFF745B9B),
      category: FeatureCategory.advanced,
      capabilities: [
        'Rule-based and AI-assisted bundling',
        'Immediate pricing updates',
        'Savings explanation on offer cards',
      ],
    ),
    TravelFeature(
      id: 'predictive_pricing',
      title: 'Predictive Pricing',
      subtitle: 'Book-now guidance with clear confidence.',
      description:
          'Help users understand price trends, alerting, and timing recommendations before they commit.',
      icon: Icons.insights_rounded,
      tone: Color(0xFF1A7D63),
      category: FeatureCategory.advanced,
      capabilities: [
        'Trend charting and watchlists',
        'Buy now versus wait logic',
        'Search and detail page alert opt-ins',
      ],
    ),
    TravelFeature(
      id: 'recommendations',
      title: 'Personalized Recommendations',
      subtitle: 'Home feeds and upsells tuned to behavior.',
      description:
          'Rank content and offers using trip history, intent signals, and preference data.',
      icon: Icons.favorite_rounded,
      tone: Color(0xFFAF6C7B),
      category: FeatureCategory.advanced,
      capabilities: [
        'Context-aware home feed modules',
        'Behavior-driven upsells',
        'Dismiss and preference learning actions',
      ],
    ),
    TravelFeature(
      id: 'supplier_management',
      title: 'Supplier Management System',
      subtitle: 'Backend-grade visibility for supply health.',
      description:
          'Track onboarding, availability sync, pricing freshness, and quality performance across suppliers.',
      icon: Icons.hub_rounded,
      tone: Color(0xFF5A6677),
      category: FeatureCategory.advanced,
      capabilities: [
        'Onboarding and contract metadata',
        'Inventory sync monitoring',
        'Quality scoring and fulfillment visibility',
      ],
    ),
    TravelFeature(
      id: 'payments',
      title: 'Multi-Currency Payment',
      subtitle: 'Localized totals with conversion clarity.',
      description:
          'Show and charge supported currencies while keeping FX logic transparent before payment.',
      icon: Icons.currency_exchange_rounded,
      tone: Color(0xFF0F6A88),
      category: FeatureCategory.advanced,
      capabilities: [
        'Currency selector in shopping and checkout',
        'Localized display totals',
        'Explicit charged amount and currency',
      ],
    ),
    TravelFeature(
      id: 'risk_tools',
      title: 'Risk Assessment Tools',
      subtitle: 'Trip risk scores tied to actionable mitigation.',
      description:
          'Estimate risk using destination, season, weather, and itinerary composition, then guide next steps.',
      icon: Icons.health_and_safety_rounded,
      tone: Color(0xFFA45B43),
      category: FeatureCategory.advanced,
      capabilities: [
        'Destination risk score and rationale',
        'Mitigation suggestions',
        'Insurance and advisory linkage',
      ],
    ),
    TravelFeature(
      id: 'sustainable',
      title: 'Sustainable Travel Options',
      subtitle: 'Eco signals built into discovery and checkout.',
      description:
          'Highlight lower-impact products with badges, filters, and carbon visibility.',
      icon: Icons.eco_rounded,
      tone: Color(0xFF2B7D57),
      category: FeatureCategory.advanced,
      capabilities: [
        'Sustainability filters and boosts',
        'Impact indicators in booking flows',
        'Eco-centric sorting and merchandising',
      ],
    ),
    TravelFeature(
      id: 'safety_monitoring',
      title: 'Traveler Safety Monitoring',
      subtitle: 'Near real-time alerts while travelers are moving.',
      description:
          'Monitor disruptions, weather, and incidents during active trips with support shortcuts.',
      icon: Icons.security_update_good_rounded,
      tone: Color(0xFF8A6E4A),
      category: FeatureCategory.advanced,
      capabilities: [
        'Location-aware alerting with consent',
        'Emergency actions and contact shortcuts',
        'Live disruption monitoring during travel',
      ],
    ),
  ];

  static const _baliGallery = <TravelGalleryImage>[
    TravelGalleryImage(
      label: 'Destination',
      caption: 'Bright beachfront arrival with a clean horizon and soft sand.',
      imagePath: 'assets/images/destinations/bali_beach.jpg',
    ),
    TravelGalleryImage(
      label: 'Hotel',
      caption: 'Infinity pool deck positioned for late-afternoon light.',
      imagePath: 'assets/images/hotels/infinity_pool.jpg',
    ),
    TravelGalleryImage(
      label: 'Activity',
      caption: 'Ocean adventure block ready for premium add-on booking.',
      imagePath: 'assets/images/activities/ocean_adventure.jpg',
    ),
  ];

  static const _kyotoGallery = <TravelGalleryImage>[
    TravelGalleryImage(
      label: 'Destination',
      caption: 'A crisp city scene with layered streets and cultural detail.',
      imagePath: 'assets/images/destinations/kyoto_city.jpg',
    ),
    TravelGalleryImage(
      label: 'Hotel',
      caption: 'Minimal luxury room styling for design-led stays.',
      imagePath: 'assets/images/hotels/luxury_room.jpg',
    ),
    TravelGalleryImage(
      label: 'Activity',
      caption: 'Immersive cultural experience content for local discovery.',
      imagePath: 'assets/images/activities/cultural_experience.jpg',
    ),
  ];

  static const _swissGallery = <TravelGalleryImage>[
    TravelGalleryImage(
      label: 'Destination',
      caption: 'Mountain-scale scenery for wellness and nature itineraries.',
      imagePath: 'assets/images/destinations/swiss_mountains.jpg',
    ),
    TravelGalleryImage(
      label: 'Hotel',
      caption: 'Boutique interior details that keep premium stays tangible.',
      imagePath: 'assets/images/hotels/boutique_interior.jpg',
    ),
    TravelGalleryImage(
      label: 'Activity',
      caption: 'Adventure-led gallery media for alpine trail experiences.',
      imagePath: 'assets/images/activities/mountain_hike.jpg',
    ),
  ];

  static const _maldivesGallery = <TravelGalleryImage>[
    TravelGalleryImage(
      label: 'Destination',
      caption: 'Soft-sand shoreline with calm water and bright premium light.',
      imagePath: 'assets/images/destinations/island_sunrise.jpg',
    ),
    TravelGalleryImage(
      label: 'Hotel',
      caption:
          'Infinity-edge leisure deck that supports luxury stay selection.',
      imagePath: 'assets/images/hotels/infinity_pool.jpg',
    ),
    TravelGalleryImage(
      label: 'Activity',
      caption: 'Water-led add-on inventory for resort and island itineraries.',
      imagePath: 'assets/images/activities/ocean_adventure.jpg',
    ),
  ];

  static const _parisGallery = <TravelGalleryImage>[
    TravelGalleryImage(
      label: 'Destination',
      caption: 'Evening city atmosphere for culture-first short breaks.',
      imagePath: 'assets/images/destinations/paris_twilight.jpg',
    ),
    TravelGalleryImage(
      label: 'Hotel',
      caption: 'Calm, high-comfort room photography for central city stays.',
      imagePath: 'assets/images/hotels/luxury_room.jpg',
    ),
    TravelGalleryImage(
      label: 'Activity',
      caption:
          'Local experience coverage for guided tastings and museum routes.',
      imagePath: 'assets/images/activities/cultural_experience.jpg',
    ),
  ];

  static const _banffGallery = <TravelGalleryImage>[
    TravelGalleryImage(
      label: 'Destination',
      caption: 'Wide alpine panorama that sells fresh-air, nature-led trips.',
      imagePath: 'assets/images/destinations/alpine_panorama.jpg',
    ),
    TravelGalleryImage(
      label: 'Hotel',
      caption: 'Warm interior styling to keep lodge inventory tangible.',
      imagePath: 'assets/images/hotels/boutique_interior.jpg',
    ),
    TravelGalleryImage(
      label: 'Activity',
      caption: 'Adventure trail content positioned for upsell momentum.',
      imagePath: 'assets/images/activities/mountain_hike.jpg',
    ),
  ];

  static const _standardTrustBadges = <TravelTrustBadge>[
    TravelTrustBadge(
      label: 'Verified partner',
      detail: 'Supplier quality and inventory freshness reviewed weekly.',
      icon: Icons.verified_rounded,
      tone: Color(0xFF0A4ABF),
    ),
    TravelTrustBadge(
      label: 'Flexible booking',
      detail: 'Selected rooms and experiences support no-fee changes.',
      icon: Icons.restart_alt_rounded,
      tone: Color(0xFF2B7D57),
    ),
    TravelTrustBadge(
      label: 'Protected checkout',
      detail: 'Secure payment and live traveler support after purchase.',
      icon: Icons.lock_rounded,
      tone: Color(0xFF7A5AF8),
    ),
  ];

  static const _standardPolicies = <TravelPolicy>[
    TravelPolicy(
      title: 'Confirmation policy',
      detail: 'Flights and stays confirm instantly on supported inventory.',
      icon: Icons.bolt_rounded,
    ),
    TravelPolicy(
      title: 'Cancellation window',
      detail: 'Free cancellation available up to 72 hours before departure.',
      icon: Icons.event_available_rounded,
    ),
    TravelPolicy(
      title: 'Support coverage',
      detail: 'In-app trip support remains active before and during travel.',
      icon: Icons.support_agent_rounded,
    ),
  ];

  static const _baliPriceSummary = <TravelPriceLine>[
    TravelPriceLine(label: 'Flights and premium transfer', value: '\$780'),
    TravelPriceLine(label: '5-night villa stay', value: '\$1,120'),
    TravelPriceLine(label: 'Private island experience credit', value: '\$240'),
    TravelPriceLine(
      label: 'Dynamic package savings',
      value: '-\$160',
      emphasized: true,
    ),
  ];

  static const _kyotoPriceSummary = <TravelPriceLine>[
    TravelPriceLine(label: 'Flights and rail arrival', value: '\$860'),
    TravelPriceLine(label: '5-night design stay', value: '\$1,180'),
    TravelPriceLine(label: 'Guide and culture credit', value: '\$310'),
    TravelPriceLine(
      label: 'Bundled booking savings',
      value: '-\$150',
      emphasized: true,
    ),
  ];

  static const _zurichPriceSummary = <TravelPriceLine>[
    TravelPriceLine(label: 'Flights and rail transfers', value: '\$980'),
    TravelPriceLine(label: '6-night wellness lodge', value: '\$1,420'),
    TravelPriceLine(label: 'Spa and alpine activity credit', value: '\$390'),
    TravelPriceLine(
      label: 'Smart package savings',
      value: '-\$180',
      emphasized: true,
    ),
  ];

  static const _maldivesPriceSummary = <TravelPriceLine>[
    TravelPriceLine(label: 'Flights and speedboat arrival', value: '\$1,140'),
    TravelPriceLine(label: '4-night resort suite', value: '\$1,460'),
    TravelPriceLine(label: 'Lagoon experience credit', value: '\$420'),
    TravelPriceLine(
      label: 'Resort bundle savings',
      value: '-\$180',
      emphasized: true,
    ),
  ];

  static const _parisPriceSummary = <TravelPriceLine>[
    TravelPriceLine(label: 'Flights and city transfer', value: '\$840'),
    TravelPriceLine(label: '4-night boutique stay', value: '\$1,060'),
    TravelPriceLine(label: 'Culture and dining credit', value: '\$290'),
    TravelPriceLine(
      label: 'Package savings',
      value: '-\$130',
      emphasized: true,
    ),
  ];

  static const _banffPriceSummary = <TravelPriceLine>[
    TravelPriceLine(label: 'Flights and scenic transfer', value: '\$930'),
    TravelPriceLine(label: '5-night lodge stay', value: '\$1,280'),
    TravelPriceLine(label: 'Outdoor experience credit', value: '\$340'),
    TravelPriceLine(label: 'Bundle savings', value: '-\$170', emphasized: true),
  ];

  static const _baliInclusions = <String>[
    'Round-trip flights with airport pickup',
    'Beachfront breakfast service for two',
    'Island hopping concierge coordination',
    'Priority support and flexible rooming',
  ];

  static const _kyotoInclusions = <String>[
    'Round-trip flights and rail transfer',
    'Design-forward stay with breakfast',
    'Private guide planning and reservations',
    'Tea and culture experience credit',
  ];

  static const _zurichInclusions = <String>[
    'Flights and rail-first resort transfer',
    'Spa access and wellness breakfast',
    'Flexible wellness and hike routing',
    'Safety and weather monitoring',
  ];

  static const _maldivesInclusions = <String>[
    'Flights and lagoon transfer support',
    'Resort breakfast and sunset deck access',
    'Marine activity planning concierge',
    'Protected traveler assistance',
  ];

  static const _parisInclusions = <String>[
    'Flights and central arrival transfer',
    'Boutique hotel with daily breakfast',
    'Museum and dining reservation support',
    'Flexible city itinerary curation',
  ];

  static const _banffInclusions = <String>[
    'Flights and mountain transfer support',
    'Scenic lodge stay with breakfast',
    'Adventure and recovery balance planning',
    'Live weather and safety alerts',
  ];

  static const _baliStayOptions = <TravelStayOption>[
    TravelStayOption(
      id: 'bali_cliff_villa',
      title: 'Cliffside Pool Villa',
      subtitle: 'Ocean-facing suite with transfer and floating breakfast.',
      imagePath: 'assets/images/hotels/infinity_pool.jpg',
      priceDelta: 0,
      priceDeltaLabel: 'Included',
      rating: 4.9,
      highlights: ['Pool deck', 'Breakfast', 'Private transfer'],
    ),
    TravelStayOption(
      id: 'bali_garden_suite',
      title: 'Garden Serenity Suite',
      subtitle: 'Quiet indoor-outdoor stay with spa and lounge access.',
      imagePath: 'assets/images/hotels/luxury_room.jpg',
      priceDelta: 180,
      priceDeltaLabel: '+\$180',
      rating: 4.8,
      highlights: ['Spa access', 'Late checkout', 'Garden terrace'],
    ),
  ];

  static const _kyotoStayOptions = <TravelStayOption>[
    TravelStayOption(
      id: 'kyoto_design_ryokan',
      title: 'Higashiyama Design Ryokan',
      subtitle: 'Quiet lanes, design finish, and concierge tea rituals.',
      imagePath: 'assets/images/hotels/luxury_room.jpg',
      priceDelta: 0,
      priceDeltaLabel: 'Included',
      rating: 4.9,
      highlights: ['Breakfast', 'Tea service', 'Walkable district'],
    ),
    TravelStayOption(
      id: 'kyoto_courtyard_suite',
      title: 'Gion Courtyard Suite',
      subtitle: 'Boutique interior with evening tasting and local host.',
      imagePath: 'assets/images/hotels/boutique_interior.jpg',
      priceDelta: 220,
      priceDeltaLabel: '+\$220',
      rating: 4.9,
      highlights: ['Private host', 'Courtyard', 'Evening tasting'],
    ),
  ];

  static const _zurichStayOptions = <TravelStayOption>[
    TravelStayOption(
      id: 'zurich_lake_suite',
      title: 'Lakefront Wellness Suite',
      subtitle: 'Spa-led stay with mountain transfer and steam access.',
      imagePath: 'assets/images/hotels/luxury_room.jpg',
      priceDelta: 0,
      priceDeltaLabel: 'Included',
      rating: 4.8,
      highlights: ['Spa access', 'Lake view', 'Rail transfer'],
    ),
    TravelStayOption(
      id: 'zurich_lodge_room',
      title: 'Alpine Lodge Retreat',
      subtitle: 'Warm textures, wellness rituals, and scenic breakfast room.',
      imagePath: 'assets/images/hotels/boutique_interior.jpg',
      priceDelta: 190,
      priceDeltaLabel: '+\$190',
      rating: 4.8,
      highlights: ['Wellness ritual', 'Breakfast room', 'Mountain shuttle'],
    ),
  ];

  static const _maldivesStayOptions = <TravelStayOption>[
    TravelStayOption(
      id: 'maldives_overwater',
      title: 'Overwater Horizon Villa',
      subtitle: 'Lagoon access, deck dining, and sunrise arrival service.',
      imagePath: 'assets/images/hotels/infinity_pool.jpg',
      priceDelta: 0,
      priceDeltaLabel: 'Included',
      rating: 4.8,
      highlights: ['Lagoon deck', 'Sunrise view', 'Butler assist'],
    ),
    TravelStayOption(
      id: 'maldives_beach_suite',
      title: 'Beach Garden Residence',
      subtitle: 'Soft-sand entry with larger lounge and family flexibility.',
      imagePath: 'assets/images/hotels/luxury_room.jpg',
      priceDelta: 240,
      priceDeltaLabel: '+\$240',
      rating: 4.8,
      highlights: ['Beach access', 'Lounge area', 'Family ready'],
    ),
  ];

  static const _parisStayOptions = <TravelStayOption>[
    TravelStayOption(
      id: 'paris_boutique',
      title: 'Rive Gauche Boutique Room',
      subtitle: 'Design-led stay near galleries, dining, and evening walks.',
      imagePath: 'assets/images/hotels/luxury_room.jpg',
      priceDelta: 0,
      priceDeltaLabel: 'Included',
      rating: 4.8,
      highlights: ['City center', 'Breakfast', 'Late check-in'],
    ),
    TravelStayOption(
      id: 'paris_interior_suite',
      title: 'Courtyard Interior Suite',
      subtitle: 'Quiet luxury with tasting reservations and host support.',
      imagePath: 'assets/images/hotels/boutique_interior.jpg',
      priceDelta: 210,
      priceDeltaLabel: '+\$210',
      rating: 4.9,
      highlights: ['Quiet courtyard', 'Host support', 'Tasting access'],
    ),
  ];

  static const _banffStayOptions = <TravelStayOption>[
    TravelStayOption(
      id: 'banff_view_suite',
      title: 'Panorama View Lodge',
      subtitle: 'Mountain-facing stay with recovery lounge and breakfast.',
      imagePath: 'assets/images/hotels/luxury_room.jpg',
      priceDelta: 0,
      priceDeltaLabel: 'Included',
      rating: 4.8,
      highlights: ['Mountain view', 'Breakfast', 'Recovery lounge'],
    ),
    TravelStayOption(
      id: 'banff_fireplace_room',
      title: 'Fireplace Spa Room',
      subtitle: 'Warm interior finish with hot pool and evening recovery.',
      imagePath: 'assets/images/hotels/boutique_interior.jpg',
      priceDelta: 170,
      priceDeltaLabel: '+\$170',
      rating: 4.7,
      highlights: ['Fireplace', 'Hot pool', 'Spa recovery'],
    ),
  ];

  static const _baliExperienceAddOns = <TravelExperienceAddon>[
    TravelExperienceAddon(
      id: 'bali_charter',
      title: 'Private reef charter',
      subtitle: 'Half-day ocean route with host and premium snorkel setup.',
      imagePath: 'assets/images/activities/ocean_adventure.jpg',
      price: 160,
      priceLabel: '+\$160',
      durationLabel: '4h',
      ratingLabel: '4.8',
    ),
    TravelExperienceAddon(
      id: 'bali_culture',
      title: 'Village culture session',
      subtitle: 'Small-group workshop and local craft storytelling.',
      imagePath: 'assets/images/activities/cultural_experience.jpg',
      price: 110,
      priceLabel: '+\$110',
      durationLabel: '2h',
      ratingLabel: '4.7',
    ),
  ];

  static const _kyotoExperienceAddOns = <TravelExperienceAddon>[
    TravelExperienceAddon(
      id: 'kyoto_tea',
      title: 'Private tea atelier',
      subtitle: 'Quiet ceremony session with local host and tasting notes.',
      imagePath: 'assets/images/activities/cultural_experience.jpg',
      price: 140,
      priceLabel: '+\$140',
      durationLabel: '2h',
      ratingLabel: '4.9',
    ),
    TravelExperienceAddon(
      id: 'kyoto_evening_walk',
      title: 'Evening old-town walk',
      subtitle: 'Guide-led neighborhood route with hidden dining stops.',
      imagePath: 'assets/images/destinations/kyoto_city.jpg',
      price: 95,
      priceLabel: '+\$95',
      durationLabel: '90m',
      ratingLabel: '4.8',
    ),
  ];

  static const _zurichExperienceAddOns = <TravelExperienceAddon>[
    TravelExperienceAddon(
      id: 'zurich_hike',
      title: 'Guided alpine trail',
      subtitle: 'Scenic route with premium pacing and mountain host.',
      imagePath: 'assets/images/activities/mountain_hike.jpg',
      price: 150,
      priceLabel: '+\$150',
      durationLabel: '3h',
      ratingLabel: '4.8',
    ),
    TravelExperienceAddon(
      id: 'zurich_spa',
      title: 'Thermal recovery circuit',
      subtitle: 'Wellness-led recovery block with curated timing.',
      imagePath: 'assets/images/hotels/infinity_pool.jpg',
      price: 120,
      priceLabel: '+\$120',
      durationLabel: '2h',
      ratingLabel: '4.7',
    ),
  ];

  static const _maldivesExperienceAddOns = <TravelExperienceAddon>[
    TravelExperienceAddon(
      id: 'maldives_lagoon',
      title: 'Lagoon adventure sail',
      subtitle: 'Bright-water cruise with premium host and swim stop.',
      imagePath: 'assets/images/activities/ocean_adventure.jpg',
      price: 180,
      priceLabel: '+\$180',
      durationLabel: '4h',
      ratingLabel: '4.8',
    ),
    TravelExperienceAddon(
      id: 'maldives_dinner',
      title: 'Sunset deck dinner',
      subtitle: 'Private resort dining with chef-led tasting flow.',
      imagePath: 'assets/images/hotels/infinity_pool.jpg',
      price: 130,
      priceLabel: '+\$130',
      durationLabel: '2h',
      ratingLabel: '4.9',
    ),
  ];

  static const _parisExperienceAddOns = <TravelExperienceAddon>[
    TravelExperienceAddon(
      id: 'paris_museum',
      title: 'After-hours museum route',
      subtitle: 'Curated art access with guide and timed entry.',
      imagePath: 'assets/images/activities/cultural_experience.jpg',
      price: 145,
      priceLabel: '+\$145',
      durationLabel: '3h',
      ratingLabel: '4.8',
    ),
    TravelExperienceAddon(
      id: 'paris_tasting',
      title: 'Neighborhood tasting walk',
      subtitle: 'Local dining route with sommelier-selected pairings.',
      imagePath: 'assets/images/destinations/paris_twilight.jpg',
      price: 110,
      priceLabel: '+\$110',
      durationLabel: '2h',
      ratingLabel: '4.7',
    ),
  ];

  static const _banffExperienceAddOns = <TravelExperienceAddon>[
    TravelExperienceAddon(
      id: 'banff_trail',
      title: 'Sunrise ridge hike',
      subtitle: 'High-clarity trail with guide pacing and photo stops.',
      imagePath: 'assets/images/activities/mountain_hike.jpg',
      price: 135,
      priceLabel: '+\$135',
      durationLabel: '3h',
      ratingLabel: '4.8',
    ),
    TravelExperienceAddon(
      id: 'banff_recovery',
      title: 'Nordic recovery session',
      subtitle: 'Contrast circuit and lounge recovery after the trail.',
      imagePath: 'assets/images/hotels/boutique_interior.jpg',
      price: 95,
      priceLabel: '+\$95',
      durationLabel: '90m',
      ratingLabel: '4.7',
    ),
  ];

  static const _baliReviewSummary = TravelReviewSummary(
    scoreLabel: '4.9 / 5',
    reviewCountLabel: '312 verified reviews',
    quote: 'The hotel, island routing, and activity planning felt effortless.',
    reviewer: 'Ava, luxury getaway',
  );

  static const _kyotoReviewSummary = TravelReviewSummary(
    scoreLabel: '4.9 / 5',
    reviewCountLabel: '284 verified reviews',
    quote:
        'The design stay and guided cultural pacing made Kyoto feel seamless.',
    reviewer: 'Mason, culture trip',
  );

  static const _zurichReviewSummary = TravelReviewSummary(
    scoreLabel: '4.8 / 5',
    reviewCountLabel: '226 verified reviews',
    quote: 'The wellness routing was calm, scenic, and very easy to follow.',
    reviewer: 'Lina, restorative escape',
  );

  static const _maldivesReviewSummary = TravelReviewSummary(
    scoreLabel: '4.8 / 5',
    reviewCountLabel: '198 verified reviews',
    quote: 'Strong resort coordination and genuinely premium add-on moments.',
    reviewer: 'Noah, honeymoon stay',
  );

  static const _parisReviewSummary = TravelReviewSummary(
    scoreLabel: '4.8 / 5',
    reviewCountLabel: '264 verified reviews',
    quote: 'The city stay and dining planning felt polished from day one.',
    reviewer: 'Mia, city break',
  );

  static const _banffReviewSummary = TravelReviewSummary(
    scoreLabel: '4.8 / 5',
    reviewCountLabel: '239 verified reviews',
    quote:
        'A clean balance of lodge comfort, mountain pace, and helpful support.',
    reviewer: 'Ethan, scenic retreat',
  );

  static final featuredOffers = <TravelOffer>[
    TravelOffer(
      destination: 'Bali',
      title: 'Bali Coastal Escape',
      location: 'Indonesia',
      tagline:
          'Beachfront villas, clear-water excursions, and low-friction luxury.',
      startingPrice: 2220,
      priceLabel: 'From \$2,220',
      rating: 4.9,
      accent: [const Color(0xFF0D4A5C), const Color(0xFF69B8C5)],
      imagePath: 'assets/images/destinations/bali_beach.jpg',
      gallery: _baliGallery,
      highlights: [
        'Beachfront suites',
        'Private island hopping',
        'Pool and spa inventory',
      ],
      priceSummary: _baliPriceSummary,
      inclusions: _baliInclusions,
      stayOptions: _baliStayOptions,
      experienceAddOns: _baliExperienceAddOns,
      trustBadges: _standardTrustBadges,
      reviewSummary: _baliReviewSummary,
      policies: _standardPolicies,
    ),
    TravelOffer(
      destination: 'Kyoto',
      title: 'Kyoto Design Escape',
      location: 'Japan',
      tagline: 'Zen hotels, tea workshops, and hidden neighborhood guides.',
      startingPrice: 2480,
      priceLabel: 'From \$2,480',
      rating: 4.9,
      accent: [const Color(0xFF102D3D), const Color(0xFF4E7C8D)],
      imagePath: 'assets/images/destinations/kyoto_city.jpg',
      gallery: _kyotoGallery,
      highlights: [
        'Design-forward stays',
        'Private guide booking',
        'Food and culture add-ons',
      ],
      priceSummary: _kyotoPriceSummary,
      inclusions: _kyotoInclusions,
      stayOptions: _kyotoStayOptions,
      experienceAddOns: _kyotoExperienceAddOns,
      trustBadges: _standardTrustBadges,
      reviewSummary: _kyotoReviewSummary,
      policies: _standardPolicies,
    ),
    TravelOffer(
      destination: 'Zurich',
      title: 'Swiss Alpine Wellness Week',
      location: 'Switzerland',
      tagline: 'Rail-first routing with high-margin spa inventory.',
      startingPrice: 3160,
      priceLabel: 'From \$3,160',
      rating: 4.9,
      accent: [const Color(0xFF1C495E), const Color(0xFF7FB7C9)],
      imagePath: 'assets/images/destinations/swiss_mountains.jpg',
      gallery: _swissGallery,
      highlights: [
        'Mountain wellness lodges',
        'Rail-connected route',
        'Adventure plus recovery mix',
      ],
      priceSummary: _zurichPriceSummary,
      inclusions: _zurichInclusions,
      stayOptions: _zurichStayOptions,
      experienceAddOns: _zurichExperienceAddOns,
      trustBadges: _standardTrustBadges,
      reviewSummary: _zurichReviewSummary,
      policies: _standardPolicies,
    ),
    TravelOffer(
      destination: 'Maldives',
      title: 'Maldives Sunrise Escape',
      location: 'Maldives',
      tagline:
          'Lagoon calm, overwater energy, and resort-led premium downtime.',
      startingPrice: 2940,
      priceLabel: 'From \$2,940',
      rating: 4.8,
      accent: [const Color(0xFF12486A), const Color(0xFF8FD7EA)],
      imagePath: 'assets/images/destinations/island_sunrise.jpg',
      gallery: _maldivesGallery,
      highlights: [
        'Sunrise shoreline views',
        'Resort-first stay mix',
        'Water experiences on demand',
      ],
      priceSummary: _maldivesPriceSummary,
      inclusions: _maldivesInclusions,
      stayOptions: _maldivesStayOptions,
      experienceAddOns: _maldivesExperienceAddOns,
      trustBadges: _standardTrustBadges,
      reviewSummary: _maldivesReviewSummary,
      policies: _standardPolicies,
    ),
    TravelOffer(
      destination: 'Paris',
      title: 'Paris Twilight Escape',
      location: 'France',
      tagline:
          'Elegant city evenings, boutique stays, and culture-led booking.',
      startingPrice: 2360,
      priceLabel: 'From \$2,360',
      rating: 4.8,
      accent: [const Color(0xFF2B355B), const Color(0xFFAF9AC7)],
      imagePath: 'assets/images/destinations/paris_twilight.jpg',
      gallery: _parisGallery,
      highlights: [
        'Evening city views',
        'Boutique hotel picks',
        'Culture and dining add-ons',
      ],
      priceSummary: _parisPriceSummary,
      inclusions: _parisInclusions,
      stayOptions: _parisStayOptions,
      experienceAddOns: _parisExperienceAddOns,
      trustBadges: _standardTrustBadges,
      reviewSummary: _parisReviewSummary,
      policies: _standardPolicies,
    ),
    TravelOffer(
      destination: 'Banff',
      title: 'Banff Panorama Retreat',
      location: 'Canada',
      tagline: 'Mountain air, scenic lodges, and adventure-rich planning.',
      startingPrice: 2780,
      priceLabel: 'From \$2,780',
      rating: 4.8,
      accent: [const Color(0xFF264D63), const Color(0xFF89C6D6)],
      imagePath: 'assets/images/destinations/alpine_panorama.jpg',
      gallery: _banffGallery,
      highlights: [
        'Panoramic alpine routes',
        'Lodge and spa options',
        'Hike-ready experiences',
      ],
      priceSummary: _banffPriceSummary,
      inclusions: _banffInclusions,
      stayOptions: _banffStayOptions,
      experienceAddOns: _banffExperienceAddOns,
      trustBadges: _standardTrustBadges,
      reviewSummary: _banffReviewSummary,
      policies: _standardPolicies,
    ),
  ];

  static final exploreMedia = <ExploreMediaCard>[
    ExploreMediaCard(
      category: ExploreMediaCategory.destination,
      eyebrow: 'Destination',
      title: 'Bali Coastal Light',
      subtitle: 'Indonesia',
      caption: 'Bright shoreline framing for package-led discovery.',
      imagePath: 'assets/images/destinations/bali_beach.jpg',
      offer: featuredOffers[0],
    ),
    ExploreMediaCard(
      category: ExploreMediaCategory.destination,
      eyebrow: 'Destination',
      title: 'Kyoto City Layers',
      subtitle: 'Japan',
      caption: 'Clean urban detail for culture-first itineraries.',
      imagePath: 'assets/images/destinations/kyoto_city.jpg',
      offer: featuredOffers[1],
    ),
    ExploreMediaCard(
      category: ExploreMediaCategory.destination,
      eyebrow: 'Destination',
      title: 'Swiss Mountain Escape',
      subtitle: 'Switzerland',
      caption: 'High-clarity alpine scenery for wellness and rail trips.',
      imagePath: 'assets/images/destinations/swiss_mountains.jpg',
      offer: featuredOffers[2],
    ),
    ExploreMediaCard(
      category: ExploreMediaCategory.destination,
      eyebrow: 'Destination',
      title: 'Maldives Sunrise Coast',
      subtitle: 'Maldives',
      caption: 'Soft shoreline imagery for premium island package discovery.',
      imagePath: 'assets/images/destinations/island_sunrise.jpg',
      offer: featuredOffers[3],
    ),
    ExploreMediaCard(
      category: ExploreMediaCategory.destination,
      eyebrow: 'Destination',
      title: 'Paris Evening Glow',
      subtitle: 'France',
      caption: 'Atmospheric city photography for design-led urban trips.',
      imagePath: 'assets/images/destinations/paris_twilight.jpg',
      offer: featuredOffers[4],
    ),
    ExploreMediaCard(
      category: ExploreMediaCategory.destination,
      eyebrow: 'Destination',
      title: 'Banff Scenic Panorama',
      subtitle: 'Canada',
      caption: 'Wide mountain framing for nature-first travel decisions.',
      imagePath: 'assets/images/destinations/alpine_panorama.jpg',
      offer: featuredOffers[5],
    ),
    ExploreMediaCard(
      category: ExploreMediaCategory.stay,
      eyebrow: 'Stay',
      title: 'Infinity Pool Deck',
      subtitle: 'Outdoor leisure and sunset views',
      caption:
          'Premium resort imagery that supports higher-value stay selection.',
      imagePath: 'assets/images/hotels/infinity_pool.jpg',
      offer: featuredOffers[0],
    ),
    ExploreMediaCard(
      category: ExploreMediaCategory.stay,
      eyebrow: 'Stay',
      title: 'Minimal Luxury Room',
      subtitle: 'Quiet materials and premium finish',
      caption: 'Editorial room detail for design-led hotel booking.',
      imagePath: 'assets/images/hotels/luxury_room.jpg',
      offer: featuredOffers[1],
    ),
    ExploreMediaCard(
      category: ExploreMediaCategory.stay,
      eyebrow: 'Stay',
      title: 'Boutique Interior',
      subtitle: 'Warm textures and calm lighting',
      caption: 'Stay photography that keeps premium inventory tangible.',
      imagePath: 'assets/images/hotels/boutique_interior.jpg',
      offer: featuredOffers[2],
    ),
    ExploreMediaCard(
      category: ExploreMediaCategory.activity,
      eyebrow: 'Activity',
      title: 'Ocean Adventure',
      subtitle: 'Water-led day experiences',
      caption: 'Bright activity media for high-intent add-on booking.',
      imagePath: 'assets/images/activities/ocean_adventure.jpg',
      offer: featuredOffers[0],
    ),
    ExploreMediaCard(
      category: ExploreMediaCategory.activity,
      eyebrow: 'Activity',
      title: 'Cultural Workshop',
      subtitle: 'Local craft and story-rich moments',
      caption:
          'Experience imagery that sells immersion instead of just availability.',
      imagePath: 'assets/images/activities/cultural_experience.jpg',
      offer: featuredOffers[1],
    ),
    ExploreMediaCard(
      category: ExploreMediaCategory.activity,
      eyebrow: 'Activity',
      title: 'Alpine Trail Experience',
      subtitle: 'Adventure pacing with mountain scale',
      caption: 'Activity content for mixed wellness and adventure itineraries.',
      imagePath: 'assets/images/activities/mountain_hike.jpg',
      offer: featuredOffers[2],
    ),
  ];

  static List<ExploreMediaCard> mediaByCategory(ExploreMediaCategory category) {
    return exploreMedia
        .where((card) => card.category == category)
        .toList(growable: false);
  }

  static const itineraryTemplate = <ItineraryStop>[
    ItineraryStop(
      dayLabel: 'Day 1',
      timeLabel: '08:10',
      title: 'Flight arrival and premium transfer',
      subtitle: 'Smart handoff from airport to hotel with live tracking.',
      icon: Icons.directions_car_rounded,
    ),
    ItineraryStop(
      dayLabel: 'Day 1',
      timeLabel: '14:00',
      title: 'Hotel check-in and local orientation',
      subtitle: 'Flexible early-arrival support and concierge notes.',
      icon: Icons.hotel_rounded,
    ),
    ItineraryStop(
      dayLabel: 'Day 2',
      timeLabel: '10:30',
      title: 'Private city guide experience',
      subtitle: 'Local storytelling tuned to traveler interests.',
      icon: Icons.badge_rounded,
    ),
    ItineraryStop(
      dayLabel: 'Day 3',
      timeLabel: '16:00',
      title: 'Signature local experience',
      subtitle: 'Bookable add-on synced to the trip timeline.',
      icon: Icons.local_activity_rounded,
    ),
    ItineraryStop(
      dayLabel: 'Day 4',
      timeLabel: '09:00',
      title: 'Departure readiness and advisory check',
      subtitle: 'Insurance, transfer, and live travel notice summary.',
      icon: Icons.flight_rounded,
    ),
  ];

  static const advisoryAlerts = <AdvisoryAlert>[
    AdvisoryAlert(
      title: 'Weather Notice',
      level: 'Moderate',
      message: 'High winds are expected in mountain zones after 18:00.',
      icon: Icons.cloudy_snowing,
      tone: Color(0xFFD8B46A),
    ),
    AdvisoryAlert(
      title: 'Entry Requirement Update',
      level: 'Action',
      message: 'Digital arrival form required 72 hours before departure.',
      icon: Icons.fact_check_rounded,
      tone: Color(0xFF1B5A7A),
    ),
    AdvisoryAlert(
      title: 'Transit Reliability',
      level: 'Watch',
      message: 'Regional rail services are running with minor delays today.',
      icon: Icons.train_rounded,
      tone: Color(0xFFCC6F57),
    ),
  ];

  static const supplierMetrics = <SupplierMetric>[
    SupplierMetric(
      label: 'Healthy suppliers',
      value: '128',
      delta: '+12% QoQ',
      tone: Color(0xFF2B7D57),
    ),
    SupplierMetric(
      label: 'Inventory freshness',
      value: '96.4%',
      delta: '+3.1 pts',
      tone: Color(0xFF1B5A7A),
    ),
    SupplierMetric(
      label: 'Bundle attach rate',
      value: '41%',
      delta: '+8 pts',
      tone: Color(0xFFD7745F),
    ),
    SupplierMetric(
      label: 'Booking failure risk',
      value: '1.8%',
      delta: '-0.6 pts',
      tone: Color(0xFF745B9B),
    ),
  ];

  static const marketOpportunities = <MarketOpportunity>[
    MarketOpportunity(
      title: 'AI-assisted trip conversion',
      metric: '2.1x higher checkout intent',
      description:
          'Travelers respond when discovery becomes a guided planning experience rather than a filter wall.',
    ),
    MarketOpportunity(
      title: 'Premium bundles for families and groups',
      metric: '34% higher order value',
      description:
          'Packages with insurance, private transfer, and guide inventory create cleaner margins and less churn.',
    ),
    MarketOpportunity(
      title: 'Safety and sustainability differentiation',
      metric: '18% stronger retention',
      description:
          'Trust products improve repeat usage when they are visible before and during travel.',
    ),
  ];

  static const priceTrend = <PricePoint>[
    PricePoint(label: 'Mon', value: 2280),
    PricePoint(label: 'Tue', value: 2210),
    PricePoint(label: 'Wed', value: 2175),
    PricePoint(label: 'Thu', value: 2140),
    PricePoint(label: 'Fri', value: 2190),
    PricePoint(label: 'Sat', value: 2245),
  ];

  static const groupMembers = <GroupMember>[
    GroupMember(name: 'Ava', role: 'Organizer', status: 'Paid'),
    GroupMember(name: 'Noah', role: 'Guest', status: 'Voting'),
    GroupMember(name: 'Mia', role: 'Guest', status: 'Documents ready'),
    GroupMember(name: 'Ethan', role: 'Guest', status: 'Insurance pending'),
  ];

  static List<TravelFeature> byCategory(FeatureCategory category) {
    return allFeatures
        .where((feature) => feature.category == category)
        .toList();
  }

  static String bannerImageForDestination(String destination) {
    return switch (destination) {
      'Bali' => 'assets/images/destinations/bali_beach.jpg',
      'Kyoto' || 'Marrakech' => 'assets/images/destinations/kyoto_city.jpg',
      'Reykjavik' => 'assets/images/destinations/alpine_panorama.jpg',
      _ => 'assets/images/destinations/swiss_mountains.jpg',
    };
  }
}
