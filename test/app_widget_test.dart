import 'package:bconnect_ai/app/app.dart';
import 'package:bconnect_ai/core/models/user_profile.dart';
import 'package:bconnect_ai/core/providers/app_providers.dart';
import 'package:bconnect_ai/core/storage/local_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<Widget> _buildTestApp({
  bool onboardingCompleted = false,
  String languageCode = 'en',
}) async {
  SharedPreferences.setMockInitialValues({});
  final sp = await SharedPreferences.getInstance();
  final storage = LocalStorageService(sp);
  await storage.savePreferences(
    UserPreferences(
      onboardingCompleted: onboardingCompleted,
      languageCode: languageCode,
    ),
  );
  final initData = await InitialAppData.load(storage);

  return ProviderScope(
    overrides: [
      storageRepositoryProvider.overrideWithValue(storage),
      initialAppDataProvider.overrideWithValue(initData),
    ],
    child: const BConnectApp(),
  );
}

void main() {
  testWidgets('Welcome screen renders and switches to Tamil', (tester) async {
    final app = await _buildTestApp(onboardingCompleted: false);
    await tester.pumpWidget(app);
    await tester.pumpAndSettle();

    expect(find.text('BConnect AI'), findsOneWidget);
    expect(find.text('Connect. Create. Grow.'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('தமிழ்'));
    await tester.pumpAndSettle();

    expect(find.text('தொடங்கலாம்'), findsOneWidget);
  });

  testWidgets('Responsive home & navigation across all 5 modules', (
    tester,
  ) async {
    for (final width in [320.0, 390.0, 768.0, 1024.0, 1440.0]) {
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1.0;

      final app = await _buildTestApp(onboardingCompleted: true);
      await tester.pumpWidget(app);
      await tester.pumpAndSettle();

      expect(find.text('Your Business Journey'), findsOneWidget);

      await tester.tap(find.text('Network').first);
      await tester.pumpAndSettle();
      expect(find.text('My Network'), findsOneWidget);

      await tester.tap(find.text('Progress').first);
      await tester.pumpAndSettle();
      expect(find.text('My Progress'), findsOneWidget);

      await tester.tap(find.text('Grow').first);
      await tester.pumpAndSettle();
      expect(find.text('Grow My Business'), findsOneWidget);

      await tester.tap(find.text('Earnings').first);
      await tester.pumpAndSettle();
      expect(find.text('My Earnings'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    }
  });
}
