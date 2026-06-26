import 'package:flutter/material.dart';

import 'screens/carbon_tracker_screen.dart';
import 'screens/certifications_screen.dart';
import 'screens/challenges_screen.dart';
import 'screens/community_forum_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/educational_screen.dart';
import 'screens/energy_tips_screen.dart';
import 'screens/product_suggestions_screen.dart';
import 'screens/recipes_screen.dart';
import 'screens/travel_screen.dart';
import 'screens/waste_tracker_screen.dart';
import 'theme/app_theme.dart';

/// A feature module surfaced on the Home page and in the navigation drawer.
class AppModule {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final WidgetBuilder builder;

  const AppModule({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.builder,
  });
}

/// The 11 functional modules from the specification.
const List<AppModule> appModules = [
  AppModule(
    title: 'Carbon Tracker',
    subtitle: 'Measure your footprint',
    icon: Icons.cloud_outlined,
    color: AppColors.forest,
    builder: _carbon,
  ),
  AppModule(
    title: 'Eco Products',
    subtitle: 'Greener alternatives',
    icon: Icons.shopping_bag_outlined,
    color: AppColors.leaf,
    builder: _products,
  ),
  AppModule(
    title: 'Challenges',
    subtitle: 'Build better habits',
    icon: Icons.flag_outlined,
    color: AppColors.sun,
    builder: _challenges,
  ),
  AppModule(
    title: 'Certifications',
    subtitle: 'Decode eco-labels',
    icon: Icons.verified_outlined,
    color: AppColors.water,
    builder: _certs,
  ),
  AppModule(
    title: 'Waste Tracker',
    subtitle: 'Cut what you bin',
    icon: Icons.recycling,
    color: AppColors.earth,
    builder: _waste,
  ),
  AppModule(
    title: 'Recipes',
    subtitle: 'Low-carbon meals',
    icon: Icons.restaurant_outlined,
    color: AppColors.forest,
    builder: _recipes,
  ),
  AppModule(
    title: 'Energy Tips',
    subtitle: 'Save power at home',
    icon: Icons.bolt_outlined,
    color: AppColors.sun,
    builder: _energy,
  ),
  AppModule(
    title: 'Eco Travel',
    subtitle: 'Greener journeys',
    icon: Icons.directions_bus_outlined,
    color: AppColors.water,
    builder: _travel,
  ),
  AppModule(
    title: 'Community',
    subtitle: 'Share & support',
    icon: Icons.groups_outlined,
    color: AppColors.leaf,
    builder: _forum,
  ),
  AppModule(
    title: 'Dashboard',
    subtitle: 'Your progress',
    icon: Icons.insights_outlined,
    color: AppColors.forest,
    builder: _dashboard,
  ),
  AppModule(
    title: 'Learn',
    subtitle: 'Articles & videos',
    icon: Icons.menu_book_outlined,
    color: AppColors.earth,
    builder: _education,
  ),
];

// Top-level builder functions (const-friendly tear-offs).
Widget _carbon(BuildContext _) => const CarbonTrackerScreen();
Widget _products(BuildContext _) => const ProductSuggestionsScreen();
Widget _challenges(BuildContext _) => const ChallengesScreen();
Widget _certs(BuildContext _) => const CertificationsScreen();
Widget _waste(BuildContext _) => const WasteTrackerScreen();
Widget _recipes(BuildContext _) => const RecipesScreen();
Widget _energy(BuildContext _) => const EnergyTipsScreen();
Widget _travel(BuildContext _) => const TravelScreen();
Widget _forum(BuildContext _) => const CommunityForumScreen();
Widget _dashboard(BuildContext _) => const DashboardScreen();
Widget _education(BuildContext _) => const EducationalScreen();
