// Basic smoke test for the Sustainable Living Guide home page.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:sustainable_living_guide/screens/home_screen.dart';
import 'package:sustainable_living_guide/services/app_state.dart';
import 'package:sustainable_living_guide/services/storage_service.dart';
import 'package:sustainable_living_guide/theme/app_theme.dart';

void main() {
  testWidgets('Home page shows the app title and modules', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.create();

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AppState(storage),
        child: MaterialApp(theme: AppTheme.light, home: const HomeScreen()),
      ),
    );
    await tester.pump();

    expect(find.text('Sustainable Living Guide'), findsOneWidget);
    expect(find.text('Explore modules'), findsOneWidget);
    expect(find.text('Carbon Tracker'), findsOneWidget);
  });
}
