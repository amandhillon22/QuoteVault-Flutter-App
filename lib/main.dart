import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/theme/app_theme.dart';
import 'ui/screens/auth_gate.dart';

import 'core/services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://alznkwduaxdcgvctmwkw.supabase.co',
    anonKey: 'sb_publishable_Aq_CUp0CeZu_zSyZeczloQ_K-Tz3lM_',
  );
  
  await NotificationService.initialize();
  // Request permissions immediately for simplicity in this demo
  await NotificationService.requestPermissions();
  await NotificationService.scheduleDailyNotification();

  runApp(const ProviderScope(child: QuoteVaultApp()));
}

class QuoteVaultApp extends StatelessWidget {
  const QuoteVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuoteVault',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const AuthGate(), // Handles Session Persistence
    );
  }
}