import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import '../home_screen.dart';
import 'login_screen.dart';

/// Shown when Firebase has not been configured yet. The app stays usable in a
/// demo mode and explains exactly how to switch real authentication on.
class FirebaseSetupScreen extends StatelessWidget {
  const FirebaseSetupScreen({super.key});

  static const _steps = [
    'Create a Firebase project at console.firebase.google.com',
    'In the project, enable Authentication → Sign-in method → Email/Password',
    'Install the CLI:  dart pub global activate flutterfire_cli',
    'Run  flutterfire configure  in this project folder',
    'It rewrites lib/firebase_options.dart with your real keys — then restart the app',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 12),
            Center(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(color: AppColors.mint, shape: BoxShape.circle),
                child: const Icon(Icons.lock_outline, size: 44, color: AppColors.forest),
              ),
            ),
            const SizedBox(height: 16),
            Text('Sign-in not configured yet',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(
              'Login & signup are ready in the code — they just need a Firebase '
              'project to connect to. Follow these steps to switch them on:',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade700),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: List.generate(_steps.length, (i) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 12,
                            backgroundColor: AppColors.forest,
                            child: Text('${i + 1}',
                                style: const TextStyle(color: Colors.white, fontSize: 12)),
                          ),
                          const SizedBox(width: 12),
                          Expanded(child: Text(_steps[i], style: const TextStyle(fontSize: 13.5))),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const HomeScreen()),
              ),
              icon: const Icon(Icons.explore_outlined),
              label: const Text('Explore the app in demo mode'),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              ),
              icon: const Icon(Icons.preview_outlined),
              label: const Text('Preview the login screen'),
            ),
          ],
        ),
      ),
    );
  }
}
