import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/common.dart';

class _TeamMember {
  final String name;
  final String role;
  final String responsibilities;
  final String avatar;
  const _TeamMember(this.name, this.role, this.responsibilities, this.avatar);
}

/// About Us page — description of the services offered by the app.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const _services = [
    ('Track your impact', 'Log activities and watch your carbon and waste footprint over time.', Icons.insights),
    ('Build greener habits', 'Join challenges and follow practical tips for energy, water and food.', Icons.flag),
    ('Shop sustainably', 'Discover eco-friendly products and learn to read green certifications.', Icons.shopping_bag),
    ('Eat with the planet in mind', 'Cook low-carbon, low-waste recipes with seasonal ingredients.', Icons.restaurant),
    ('Learn & connect', 'Read educational content and share your journey with the community.', Icons.groups),
  ];

  static const _team = [
    _TeamMember('Kehinde Michael Adeyemi', 'Team Lead', '', 'assets/images/avatar_kehinde.png'),
    _TeamMember('Philip Bobby Clement', 'Assistant Team Lead', '', 'assets/images/avatar_philip.png'),
    _TeamMember('Chionye Chris Okpochini', 'Developer', '', 'assets/images/avatar_chionye.png'),
    _TeamMember('Matin Oluwatomiwa Kassim', 'Developer', '', 'assets/images/avatar_matin.png'),
    _TeamMember('Lucy Muakpen Ighodalo Nnaji', 'Developer', '', 'assets/images/avatar_lucy.png'),
    _TeamMember('Vanessa Uche Ike', 'Designer', '', 'assets/images/avatar_vanessa.png'),
    _TeamMember('Obiajulu Jude Oranuba', 'Developer', '', 'assets/images/avatar_obiajulu.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Us')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ── App header ──────────────────────────────────────────────
          Center(
            child: Column(
              children: [
                Container(
                  width: 90,
                  height: 90,
                  decoration: const BoxDecoration(shape: BoxShape.circle),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    'assets/images/app_icon.png',
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 14),
                Text('Sustainable Living Guide',
                    style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 4),
                Text('Live well, within the planet\'s limits.',
                    style: TextStyle(color: Colors.grey.shade600)),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ── Mission ─────────────────────────────────────────────────
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Our mission',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: AppColors.forest)),
                  const SizedBox(height: 8),
                  Text(
                    'As awareness of climate change and resource depletion grows, more people want to '
                    'live sustainably  but the complexity of eco-friendly living can be overwhelming. '
                    'The Sustainable Living Guide is an all-in-one platform that educates users on '
                    'sustainable living, recommends eco-friendly products, and provides carbon-footprint '
                    'tracking tools, helping you make meaningful, lasting changes.',
                    style: TextStyle(
                        fontSize: 14, height: 1.5, color: Colors.grey.shade800),
                  ),
                ],
              ),
            ),
          ),

          // ── What we offer ───────────────────────────────────────────
          const SectionHeader('What we offer', icon: Icons.handshake_outlined),
          ..._services.map((s) => Card(
                margin: const EdgeInsets.symmetric(vertical: 5),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.mint,
                    child: Icon(s.$3, color: AppColors.forest),
                  ),
                  title: Text(s.$1,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(s.$2),
                ),
              )),

          // ── Meet the team ───────────────────────────────────────────
          const SectionHeader('Meet the team', icon: Icons.people_outline),
          ..._team.map((member) => Card(
                margin: const EdgeInsets.symmetric(vertical: 6),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Avatar
                      CircleAvatar(
                        radius: 32,
                        backgroundColor: AppColors.mint,
                        backgroundImage: AssetImage(member.avatar),
                      ),
                      const SizedBox(width: 14),
                      // Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              member.name,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: AppColors.forest),
                            ),
                            const SizedBox(height: 2),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: AppColors.mint,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                member.role,
                                style: const TextStyle(
                                    fontSize: 11,
                                    color: AppColors.forest,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),

                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )),

          const SizedBox(height: 16),
          Center(
            child: Text('Version 1.0.0',
                style:
                    TextStyle(color: Colors.grey.shade500, fontSize: 12)),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
