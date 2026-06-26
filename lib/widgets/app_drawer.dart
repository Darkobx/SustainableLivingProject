import 'package:flutter/material.dart';

import '../modules.dart';
import '../screens/about_screen.dart';
import '../screens/contact_screen.dart';
import '../screens/gallery_screen.dart';
import '../theme/app_theme.dart';

/// App-wide navigation drawer linking every module and general page.
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, this.userEmail, this.onLogout});

  /// Signed-in user's name/email (null in demo mode).
  final String? userEmail;

  /// Logout handler (null in demo mode → the tile is hidden).
  final VoidCallback? onLogout;

  void _go(BuildContext context, WidgetBuilder builder) {
    Navigator.pop(context); // close drawer
    Navigator.push(context, MaterialPageRoute(builder: builder));
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: AppColors.forest),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Icon(Icons.eco, color: Colors.white, size: 40),
                const SizedBox(height: 8),
                const Text('Sustainable Living',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                Text(userEmail ?? 'Guide',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home_outlined, color: AppColors.forest),
            title: const Text('Home'),
            onTap: () => Navigator.pop(context),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Text('MODULES',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1)),
          ),
          ...appModules.map((m) => ListTile(
                leading: Icon(m.icon, color: m.color),
                title: Text(m.title),
                onTap: () => _go(context, m.builder),
              )),
          const Divider(),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: Text('MORE',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1)),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline, color: AppColors.forest),
            title: const Text('About Us'),
            onTap: () => _go(context, (_) => const AboutScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.photo_library_outlined, color: AppColors.forest),
            title: const Text('Image Gallery'),
            onTap: () => _go(context, (_) => const GalleryScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.mail_outline, color: AppColors.forest),
            title: const Text('Contact Us'),
            onTap: () => _go(context, (_) => const ContactScreen()),
          ),
          if (onLogout != null) ...[
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: AppColors.danger),
              title: const Text('Log out', style: TextStyle(color: AppColors.danger)),
              onTap: () {
                Navigator.pop(context); // close drawer
                onLogout!();
              },
            ),
          ],
        ],
      ),
    );
  }
}
