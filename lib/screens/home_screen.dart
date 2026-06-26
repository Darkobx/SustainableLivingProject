import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../modules.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';
import 'about_screen.dart';
import 'contact_screen.dart';
import 'dashboard_screen.dart';
import 'gallery_screen.dart';
import '../widgets/app_drawer.dart';

/// Home page — entry point showing all modules, as required by the spec.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.userEmail, this.onLogout});

  /// Display name/email of the signed-in user (null in demo mode).
  final String? userEmail;

  /// Called when the user taps "Log out" (null in demo mode hides the option).
  final VoidCallback? onLogout;

  void _open(BuildContext context, WidgetBuilder builder) {
    Navigator.push(context, MaterialPageRoute(builder: builder));
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      drawer: AppDrawer(userEmail: userEmail, onLogout: onLogout),
      appBar: AppBar(
        title: const Text('Sustainable Living Guide'),
        actions: [
          IconButton(
            icon: const Icon(Icons.photo_library_outlined),
            tooltip: 'Gallery',
            onPressed: () => _open(context, (_) => const GalleryScreen()),
          ),
          IconButton(
            icon: const Icon(Icons.mail_outline),
            tooltip: 'Contact',
            onPressed: () => _open(context, (_) => const ContactScreen()),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _Hero(state: state, onOpen: _open, userEmail: userEmail)),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            sliver: SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Explore modules', style: Theme.of(context).textTheme.titleLarge),
                  Text('${appModules.length} tools',
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.15,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, i) {
                  final m = appModules[i];
                  return _ModuleCard(module: m, onTap: () => _open(context, m.builder));
                },
                childCount: appModules.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.state, required this.onOpen, this.userEmail});
  final AppState state;
  final void Function(BuildContext, WidgetBuilder) onOpen;
  final String? userEmail;

  @override
  Widget build(BuildContext context) {
    final name = userEmail?.split('@').first;
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.forest, AppColors.leaf],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (name != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Text('Hi, $name 👋',
                  style: const TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w500)),
            ),
          const Text('Live greener, every day',
              style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text(
            'Track your impact, build sustainable habits and learn as you go.',
            style: TextStyle(color: Colors.white70, fontSize: 13.5),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _MiniStat(
                value: '${state.totalCarbonKg.toStringAsFixed(0)} kg',
                label: 'CO₂ tracked',
              ),
              _MiniStat(
                value: '${state.joinedChallengeCount}',
                label: 'Challenges',
              ),
              _MiniStat(
                value: '${(state.diversionRate * 100).toStringAsFixed(0)}%',
                label: 'Waste diverted',
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.forest,
                  ),
                  onPressed: () => onOpen(context, (_) => const DashboardScreen()),
                  icon: const Icon(Icons.insights),
                  label: const Text('My dashboard'),
                ),
              ),
              const SizedBox(width: 10),
              IconButton.filledTonal(
                onPressed: () => onOpen(context, (_) => const AboutScreen()),
                icon: const Icon(Icons.info_outline, color: Colors.white),
                style: IconButton.styleFrom(backgroundColor: Colors.white24),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value,
              style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
        ],
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({required this.module, required this.onTap});
  final AppModule module;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: module.color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(module.icon, color: module.color, size: 26),
              ),
              const Spacer(),
              Text(module.title,
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
              const SizedBox(height: 2),
              Text(module.subtitle,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
            ],
          ),
        ),
      ),
    );
  }
}
