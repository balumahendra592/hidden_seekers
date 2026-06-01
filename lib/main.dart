import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';
import 'core/services/ad_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // AdMob must be initialized before the app runs
  try {
    await AdService.initialize();
  } catch (_) {}



  runApp(
    const ProviderScope(
      child: HiddenSeekersApp(),
    ),
  );
}
