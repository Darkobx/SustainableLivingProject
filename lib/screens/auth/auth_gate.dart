import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../services/auth_service.dart';
import '../../theme/app_theme.dart';
import '../home_screen.dart';
import 'login_screen.dart';

/// Decides which screen to show based on Firebase auth state.
/// Logged out → LoginScreen. Logged in → HomeScreen.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthService>();
    return StreamBuilder<User?>(
      stream: auth.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: AppColors.forest,
            body: Center(child: CircularProgressIndicator(color: Colors.white)),
          );
        }
        final user = snapshot.data;
        if (user == null) return const LoginScreen();
        return HomeScreen(
          userEmail: user.displayName?.isNotEmpty == true ? user.displayName : user.email,
          onLogout: () => auth.signOut(),
        );
      },
    );
  }
}
