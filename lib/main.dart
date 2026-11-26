import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/storage/prefs.dart';
import 'core/storage/secure_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await PrefsService.getInstance();
  final secureStorage = SecureStorageService();

  runApp(
    ProviderScope(
      child: CalleyApp(
        prefs: prefs,
        secureStorage: secureStorage,
      ),
    ),
  );
}
