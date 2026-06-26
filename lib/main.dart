import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'screens/auth/auth_gate.dart';
import 'screens/auth/firebase_setup_screen.dart';
import 'services/app_state.dart';
import 'services/auth_service.dart';
import 'services/storage_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final storage = await StorageService.create();

  // Initialise Firebase only when real config has been added. Until then the
  // app runs in demo mode instead of crashing.
  var firebaseReady = false;
  if (DefaultFirebaseOptions.isConfigured) {
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      firebaseReady = true;
    } catch (_) {
      firebaseReady = false;
    }
  }

  runApp(SustainableLivingApp(storage: storage, firebaseReady: firebaseReady));
}

class SustainableLivingApp extends StatelessWidget {
  const SustainableLivingApp({
    super.key,
    required this.storage,
    required this.firebaseReady,
  });

  final StorageService storage;
  final bool firebaseReady;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState(storage)),
        Provider<AuthService>(create: (_) => AuthService()),
      ],
      child: MaterialApp(
        title: 'Sustainable Living Guide',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: firebaseReady ? const AuthGate() : const FirebaseSetupScreen(),
      ),
    );
  }
}
