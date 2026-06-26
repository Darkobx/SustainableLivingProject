import 'package:flutter/material.dart';

import '../models/carbon_entry.dart';
import '../models/certification.dart';
import '../models/challenge.dart';
import '../models/eco_product.dart';
import '../models/educational_content.dart';
import '../models/energy_tip.dart';
import '../models/forum_post.dart';
import '../models/gallery_image.dart';
import '../models/recipe.dart';
import '../models/travel_option.dart';

/// All static seed content for the app lives here (local-only, no backend).
class MockData {
  MockData._();

  // ---- 1. Carbon Footprint Tracker -------------------------------------
  static const List<CarbonFactor> carbonFactors = [
    CarbonFactor('Transportation', 'Car (petrol)', 'km', 0.192),
    CarbonFactor('Transportation', 'Bus', 'km', 0.105),
    CarbonFactor('Transportation', 'Train', 'km', 0.041),
    CarbonFactor('Transportation', 'Flight (short haul)', 'km', 0.255),
    CarbonFactor('Energy', 'Electricity', 'kWh', 0.233),
    CarbonFactor('Energy', 'Natural gas', 'kWh', 0.184),
    CarbonFactor('Food', 'Red meat meal', 'meal', 7.2),
    CarbonFactor('Food', 'Chicken meal', 'meal', 1.6),
    CarbonFactor('Food', 'Vegetarian meal', 'meal', 0.7),
    CarbonFactor('Shopping', 'New clothing item', 'item', 15.0),
  ];

  // ---- 2. Eco-Friendly Products ----------------------------------------
  static const List<EcoProduct> products = [
    EcoProduct(
      id: 'p1',
      name: 'Stainless Steel Water Bottle',
      category: 'Kitchen',
      description:
      'Insulated, BPA-free bottle that replaces hundreds of single-use plastic bottles a year.',
      price: 24.99,
      rating: 4.8,
      ecoLabels: ['BPA-Free', 'Reusable'],
      imageUrl: 'assets/images/water_bottle.jpg',
    ),
    EcoProduct(
      id: 'p2',
      name: 'Bamboo Toothbrush (4-pack)',
      category: 'Personal Care',
      description:
      'Biodegradable bamboo handles with soft BPA-free bristles. Plastic-free packaging.',
      price: 9.50,
      rating: 4.5,
      ecoLabels: ['Biodegradable', 'Plastic-Free'],
      imageUrl: 'assets/images/toothbrush.jpg',
    ),
    EcoProduct(
      id: 'p3',
      name: 'Organic Cotton Tote Bag',
      category: 'Home',
      description:
      'GOTS-certified organic cotton tote for shopping without plastic bags.',
      price: 14.00,
      rating: 4.6,
      ecoLabels: ['Organic', 'Fair Trade'],
      imageUrl: 'assets/images/tote_bag.jpg',
    ),
    EcoProduct(
      id: 'p4',
      name: 'LED Smart Bulb',
      category: 'Appliances',
      description:
      'Energy Star rated bulb using 85% less energy than incandescent lighting.',
      price: 12.99,
      rating: 4.7,
      ecoLabels: ['Energy Star', 'Long-life'],
      imageUrl: 'assets/images/led_bulb.jpg',
    ),
    EcoProduct(
      id: 'p5',
      name: 'Beeswax Food Wraps',
      category: 'Kitchen',
      description:
      'Reusable wraps that replace cling film. Compostable at end of life.',
      price: 18.00,
      rating: 4.4,
      ecoLabels: ['Reusable', 'Compostable'],
      imageUrl: 'assets/images/beeswax_wrap.jpg',
    ),
    EcoProduct(
      id: 'p6',
      name: 'Solar Power Bank',
      category: 'Appliances',
      description:
      '20,000mAh power bank with a solar panel for off-grid charging.',
      price: 39.99,
      rating: 4.2,
      ecoLabels: ['Renewable'],
      imageUrl: 'assets/images/solar_bank.jpg',
    ),
    EcoProduct(
      id: 'p7',
      name: 'Compost Caddy',
      category: 'Home',
      description:
      'Countertop bin with charcoal filter to collect food scraps for composting.',
      price: 27.50,
      rating: 4.3,
      ecoLabels: ['Recyclable'],
      imageUrl: 'assets/images/compost_bin.jpg',
    ),
    EcoProduct(
      id: 'p8',
      name: 'Organic Fair-Trade Coffee',
      category: 'Food',
      description:
      'Shade-grown, Fair Trade certified beans supporting sustainable farms.',
      price: 15.99,
      rating: 4.9,
      ecoLabels: ['Organic', 'Fair Trade'],
      imageUrl: 'assets/images/coffee_beans.jpg',
    ),
  ];

  // ---- 3. Sustainable Living Challenges --------------------------------
  static const List<Challenge> challenges = [
    Challenge(
      id: 'c1',
      title: 'Plastic-Free Week',
      description: 'Avoid all single-use plastics for seven days.',
      category: 'Waste',
      durationDays: 7,
      difficulty: 'Medium',
    ),
    Challenge(
      id: 'c2',
      title: 'Meat-Free Monday',
      description: 'Go plant-based every Monday for a month.',
      category: 'Food',
      durationDays: 4,
      difficulty: 'Easy',
    ),
    Challenge(
      id: 'c3',
      title: 'Walk or Cycle Challenge',
      description: 'Replace short car trips with walking or cycling for 10 days.',
      category: 'Transport',
      durationDays: 10,
      difficulty: 'Medium',
    ),
    Challenge(
      id: 'c4',
      title: 'Zero Food Waste',
      description: 'Plan meals and use up leftovers — no food in the bin for 14 days.',
      category: 'Food',
      durationDays: 14,
      difficulty: 'Hard',
    ),
    Challenge(
      id: 'c5',
      title: 'Unplug Hour',
      description: 'Switch off non-essential electronics for one hour daily for a week.',
      category: 'Energy',
      durationDays: 7,
      difficulty: 'Easy',
    ),
    Challenge(
      id: 'c6',
      title: 'Shorter Showers',
      description: 'Keep showers under 5 minutes to save water for 21 days.',
      category: 'Water',
      durationDays: 21,
      difficulty: 'Medium',
    ),
  ];

  // ---- 4. Green Certifications & Labels --------------------------------
  static const List<Certification> certifications = [
    Certification(
      id: 'cert1',
      name: 'Fair Trade',
      issuer: 'Fairtrade International',
      category: 'Food',
      description:
      'Guarantees fairer prices and working conditions for farmers and workers in developing countries.',
      whatToLookFor: 'The black-and-green Fairtrade Mark on coffee, cocoa, bananas and cotton.',
      color: Color(0xFF1B5E20),
    ),
    Certification(
      id: 'cert2',
      name: 'Energy Star',
      issuer: 'US EPA',
      category: 'Energy',
      description:
      'Identifies appliances and electronics that meet strict energy-efficiency guidelines.',
      whatToLookFor: 'The blue Energy Star logo on appliances, bulbs and electronics.',
      color: Color(0xFF0277BD),
    ),
    Certification(
      id: 'cert3',
      name: 'USDA / EU Organic',
      issuer: 'USDA / European Commission',
      category: 'Food',
      description:
      'Certifies food produced without synthetic pesticides, fertilisers or GMOs.',
      whatToLookFor: 'The green leaf (EU) or USDA Organic seal on food packaging.',
      color: Color(0xFF558B2F),
    ),
    Certification(
      id: 'cert4',
      name: 'FSC',
      issuer: 'Forest Stewardship Council',
      category: 'Forestry',
      description:
      'Ensures wood and paper products come from responsibly managed forests.',
      whatToLookFor: 'The FSC tree-tick logo on paper, furniture and packaging.',
      color: Color(0xFF2E7D32),
    ),
    Certification(
      id: 'cert5',
      name: 'GOTS',
      issuer: 'Global Organic Textile Standard',
      category: 'Textile',
      description:
      'The leading standard for organic fibres, covering ecological and social criteria.',
      whatToLookFor: 'The GOTS label on clothing and home textiles.',
      color: Color(0xFF00695C),
    ),
    Certification(
      id: 'cert6',
      name: 'Rainforest Alliance',
      issuer: 'Rainforest Alliance',
      category: 'General',
      description:
      'Promotes biodiversity conservation and sustainable livelihoods for farmers.',
      whatToLookFor: 'The green frog seal on coffee, tea, chocolate and bananas.',
      color: Color(0xFF33691E),
    ),
  ];

  // ---- 5. Sustainable Recipes ------------------------------------------
  static const List<Recipe> recipes = [
    Recipe(
      id: 'r1',
      title: 'Hearty Lentil & Vegetable Soup',
      description: 'A warming, protein-rich soup made from pantry staples and seasonal veg.',
      category: 'Lunch',
      tags: ['Vegan', 'Local', 'Low-waste'],
      prepMinutes: 35,
      carbonScore: 'Low',
      ingredients: [
        '1 cup dried lentils',
        '2 carrots, diced',
        '2 celery stalks',
        '1 onion',
        '400g tinned tomatoes',
        '1L vegetable stock',
        'Mixed herbs',
      ],
      steps: [
        'Sauté onion, carrot and celery until soft.',
        'Add lentils, tomatoes and stock.',
        'Simmer 25 minutes until lentils are tender.',
        'Season and serve with day-old bread.',
      ],
      imageUrl: 'assets/images/lentil_soup.jpg',
    ),
    Recipe(
      id: 'r2',
      title: 'Seasonal Roasted Vegetable Buddha Bowl',
      description: 'Colourful bowl of roasted seasonal vegetables, grains and tahini.',
      category: 'Dinner',
      tags: ['Vegan', 'Seasonal'],
      prepMinutes: 40,
      carbonScore: 'Low',
      ingredients: [
        '1 cup cooked quinoa',
        'Seasonal root vegetables',
        '1 tin chickpeas',
        '2 tbsp tahini',
        'Lemon juice',
        'Olive oil',
      ],
      steps: [
        'Roast chopped vegetables and chickpeas at 200°C for 25 min.',
        'Whisk tahini, lemon and water into a dressing.',
        'Assemble quinoa, veg and chickpeas; drizzle dressing.',
      ],
      imageUrl: 'assets/images/buddha_bowl.jpg',
    ),
    Recipe(
      id: 'r3',
      title: 'Leftover Veg Frittata',
      description: 'Turn end-of-week vegetables into a satisfying frittata — zero waste.',
      category: 'Breakfast',
      tags: ['Vegetarian', 'Low-waste'],
      prepMinutes: 20,
      carbonScore: 'Low',
      ingredients: [
        '6 eggs',
        'Any leftover cooked vegetables',
        'Handful of cheese',
        'Salt and pepper',
      ],
      steps: [
        'Whisk eggs and season.',
        'Add leftover veg to an oven-proof pan.',
        'Pour over eggs, scatter cheese, cook then finish under the grill.',
      ],
      imageUrl: 'assets/images/frittata.jpg',
    ),
    Recipe(
      id: 'r4',
      title: 'Spiced Chickpea Wrap',
      description: 'Quick, portable lunch packed with plant protein.',
      category: 'Lunch',
      tags: ['Vegan', 'Local'],
      prepMinutes: 15,
      carbonScore: 'Low',
      ingredients: [
        '1 tin chickpeas',
        'Wholemeal wraps',
        'Cumin & paprika',
        'Salad leaves',
        'Yogurt or hummus',
      ],
      steps: [
        'Pan-fry chickpeas with spices until crisp.',
        'Fill wraps with leaves, chickpeas and a spoon of hummus.',
        'Roll and serve.',
      ],
      imageUrl: 'assets/images/chickpea_wrap.jpg',
    ),
    Recipe(
      id: 'r5',
      title: 'Banana Bread (Overripe Rescue)',
      description: 'Rescue spotty bananas instead of binning them.',
      category: 'Snack',
      tags: ['Vegetarian', 'Low-waste'],
      prepMinutes: 60,
      carbonScore: 'Medium',
      ingredients: [
        '3 overripe bananas',
        '250g flour',
        '100g sugar',
        '2 eggs',
        '80g butter',
      ],
      steps: [
        'Mash bananas, mix in wet then dry ingredients.',
        'Pour into a lined tin.',
        'Bake at 175°C for 45-50 minutes.',
      ],
      imageUrl: 'assets/images/banana_bread.jpg',
    ),
  ];

  // ---- 6. Energy Conservation Tips -------------------------------------
  static const List<EnergyTip> energyTips = [
    EnergyTip(
      id: 'e1',
      title: 'Lower the thermostat by 1°C',
      description: 'Reducing heating by a single degree can cut heating bills by up to 10%.',
      category: 'Heating & Cooling',
      impact: 'High',
      estSaving: 'Up to 10% off heating',
    ),
    EnergyTip(
      id: 'e2',
      title: 'Switch to LED lighting',
      description: 'LEDs use up to 85% less energy and last far longer than incandescent bulbs.',
      category: 'Lighting',
      impact: 'Medium',
      estSaving: '~85% lighting energy',
    ),
    EnergyTip(
      id: 'e3',
      title: 'Unplug standby devices',
      description: 'Standby power can account for up to 10% of home electricity use.',
      category: 'Appliances',
      impact: 'Medium',
      estSaving: 'Up to 10% electricity',
    ),
    EnergyTip(
      id: 'e4',
      title: 'Wash clothes at 30°C',
      description: 'Cooler washes use around 40% less energy than hot cycles.',
      category: 'Appliances',
      impact: 'Medium',
      estSaving: '~40% per wash',
    ),
    EnergyTip(
      id: 'e5',
      title: 'Consider rooftop solar',
      description: 'Generating your own renewable electricity cuts grid demand and bills.',
      category: 'Renewable',
      impact: 'High',
      estSaving: 'Varies by install',
    ),
    EnergyTip(
      id: 'e6',
      title: 'Draught-proof doors & windows',
      description: 'Sealing gaps keeps heat in and reduces wasted energy.',
      category: 'Heating & Cooling',
      impact: 'Medium',
      estSaving: '~£40/year',
    ),
  ];

  // ---- 7. Eco-Travel Options -------------------------------------------
  static const List<TravelOption> travelOptions = [
    TravelOption(
      id: 't1',
      title: 'Take the train',
      description: 'Rail produces a fraction of the emissions of flying or driving.',
      mode: 'Rail',
      co2PerKm: 0.041,
      tags: ['Low-carbon', 'Long distance'],
    ),
    TravelOption(
      id: 't2',
      title: 'Use public transit',
      description: 'Buses and trams move many people efficiently, cutting per-person emissions.',
      mode: 'Public Transit',
      co2PerKm: 0.105,
      tags: ['City', 'Affordable'],
    ),
    TravelOption(
      id: 't3',
      title: 'Cycle for short trips',
      description: 'Zero-emission and great for health — ideal under 5km.',
      mode: 'Cycling',
      co2PerKm: 0.0,
      tags: ['Zero-carbon', 'Healthy'],
    ),
    TravelOption(
      id: 't4',
      title: 'Carpool to work',
      description: 'Sharing a ride splits the emissions between passengers.',
      mode: 'Carpool',
      co2PerKm: 0.064,
      tags: ['Commute'],
    ),
    TravelOption(
      id: 't5',
      title: 'Walk when you can',
      description: 'The greenest option of all for nearby destinations.',
      mode: 'Walking',
      co2PerKm: 0.0,
      tags: ['Zero-carbon', 'Healthy'],
    ),
    TravelOption(
      id: 't6',
      title: 'Choose eco-certified stays',
      description: 'Look for hotels with Green Key or similar certifications.',
      mode: 'Stay',
      co2PerKm: 0.0,
      tags: ['Accommodation', 'Certified'],
    ),
  ];

  // ---- 8. Community Forum (seed posts) ---------------------------------
  static List<ForumPost> seedForumPosts() => [
    ForumPost(
      id: 'f1',
      author: 'Amara',
      title: 'Finished Plastic-Free Week!',
      body:
      'It was tough at the supermarket but bulk stores saved me. Down to one bag of rubbish this week.',
      category: 'Wins',
      likes: 42,
      date: DateTime(2026, 6, 2),
    ),
    ForumPost(
      id: 'f2',
      author: 'Daniel',
      title: 'Best compost bin for a flat?',
      body:
      'Living in an apartment with no garden — has anyone tried bokashi or a worm bin indoors?',
      category: 'Questions',
      likes: 12,
      date: DateTime(2026, 6, 4),
    ),
    ForumPost(
      id: 'f3',
      author: 'Priya',
      title: 'Tip: batch cook on Sundays',
      body:
      'Meal prepping cut my food waste massively and I rarely order takeaway now.',
      category: 'Tips',
      likes: 28,
      date: DateTime(2026, 6, 5),
    ),
    ForumPost(
      id: 'f4',
      author: 'Marcus',
      title: 'Joining the cycle challenge',
      body: 'Selling my second car and committing to the bike for the school run. Wish me luck!',
      category: 'Challenges',
      likes: 19,
      date: DateTime(2026, 6, 6),
    ),
  ];

  // ---- 10. Educational Content -----------------------------------------
  static const List<EducationalContent> educational = [
    EducationalContent(
      id: 'ed1',
      title: 'Understanding Your Carbon Footprint',
      type: 'Article',
      topic: 'Climate',
      summary: 'What a carbon footprint is and the biggest levers to reduce yours.',
      body:
      'Your carbon footprint is the total greenhouse gases produced by your activities, measured in CO2-equivalent. The largest contributors for most people are transport, home energy and diet. Small, consistent changes — driving less, switching to renewable energy, and eating more plant-based meals — compound into significant reductions over a year.',
      readMinutes: 5,
      imageUrl: 'assets/images/carbon_footprint.jpg',
    ),
    EducationalContent(
      id: 'ed2',
      title: 'The Circular Economy Explained',
      type: 'Infographic',
      topic: 'Waste',
      summary: 'Moving from take-make-waste to reduce, reuse and recycle.',
      body:
      'A circular economy keeps materials in use for as long as possible. Instead of disposing of products, we repair, share, refurbish and recycle them. This reduces demand for raw materials, cuts emissions and minimises waste sent to landfill.',
      readMinutes: 3,
      imageUrl: 'assets/images/circular_economy.jpg',
    ),
    EducationalContent(
      id: 'ed3',
      title: 'How Renewable Energy Works',
      type: 'Video',
      topic: 'Energy',
      summary: 'A short primer on solar, wind and hydro power.',
      body:
      'Renewable energy harnesses naturally replenished sources — sunlight, wind, water and heat from the earth. Unlike fossil fuels, these produce little to no greenhouse gas during operation. As technology costs fall, renewables are now the cheapest source of new electricity in much of the world.',
      readMinutes: 6,
      imageUrl: 'assets/images/renewable_energy.jpg',
    ),
    EducationalContent(
      id: 'ed4',
      title: 'Saving Water at Home',
      type: 'Article',
      topic: 'Water',
      summary: 'Practical ways to cut household water consumption.',
      body:
      'Fresh water is a finite resource. Shorter showers, fixing leaks, installing low-flow fittings and collecting rainwater for the garden all make a meaningful difference. Reducing hot water use also saves the energy needed to heat it.',
      readMinutes: 4,
      imageUrl: 'assets/images/saving_water.jpg',
    ),
    EducationalContent(
      id: 'ed5',
      title: 'Why Biodiversity Matters',
      type: 'Article',
      topic: 'Biodiversity',
      summary: 'How healthy ecosystems support life and the climate.',
      body:
      'Biodiversity — the variety of life on Earth — underpins the food we eat, the air we breathe and the climate we depend on. Protecting habitats, planting native species and reducing pesticide use all help ecosystems thrive.',
      readMinutes: 5,
      imageUrl: 'assets/images/biodiversity.jpg',
    ),
  ];

  // ---- Image Gallery ----------------------------------------------------
  static const List<GalleryImage> gallery = [
    GalleryImage(id: 'g1', title: 'Wind Turbines at Dawn', category: 'Renewable', imageUrl: 'assets/images/wind_turbines.jpg'),
    GalleryImage(id: 'g2', title: 'Forest Canopy', category: 'Nature', imageUrl: 'assets/images/forest_canopy.jpg'),
    GalleryImage(id: 'g3', title: 'Recycling Sorted', category: 'Recycling', imageUrl: 'assets/images/recycling_sorted.jpg'),
    GalleryImage(id: 'g4', title: 'Community Garden', category: 'Community', imageUrl: 'assets/images/community_garden.jpg'),
    GalleryImage(id: 'g5', title: 'Solar Rooftops', category: 'Renewable', imageUrl: 'assets/images/solar_rooftops.jpg'),
    GalleryImage(id: 'g6', title: 'Reusable Shopping', category: 'Lifestyle', imageUrl: 'assets/images/reusable_shopping.jpg'),
    GalleryImage(id: 'g7', title: 'Mountain Lake', category: 'Nature', imageUrl: 'assets/images/mountain_lake.jpg'),
    GalleryImage(id: 'g8', title: 'Cycling Commute', category: 'Lifestyle', imageUrl: 'assets/images/cycling_commute.jpg'),
    GalleryImage(id: 'g9', title: 'Tree Planting Day', category: 'Community', imageUrl: 'assets/images/tree_planting.jpg'),
  ];
}


