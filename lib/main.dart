import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app/app.dart';
import 'core/providers/app_providers.dart';
import 'core/storage/local_storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final storage = LocalStorageService(prefs);
  final initialData = await InitialAppData.load(storage);

  runApp(
    ProviderScope(
      overrides: [
        storageRepositoryProvider.overrideWithValue(storage),
        initialAppDataProvider.overrideWithValue(initialData),
      ],
      child: const BConnectApp(),
    ),
  );
}
