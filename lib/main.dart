import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform; // Platform detection for web-safe init
import 'package:lp_zip_app/firebase_options.dart';
import 'package:lp_zip_app/presentation/screens/auth/loading_screen.dart';
import 'package:lp_zip_app/presentation/themes/app_theme.dart';
import 'package:lp_zip_app/core/localization/language_provider.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_naver_map/flutter_naver_map.dart'; // Import Naver Map SDK

void main() {
  // Ensure that Flutter bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();
  // Defer initialization into the widget tree so web paints immediately
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LanguageProvider(),
      builder: (context, _) {
        final lang = context.read<LanguageProvider>();
        // Ensure provider loads persisted locale ASAP
        lang.load();
        return MaterialApp(
          title: 'LP Zip',
          theme: AppTheme.theme(Brightness.light),
          locale: context.watch<LanguageProvider>().locale,
          supportedLocales: const [Locale('en'), Locale('ko')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const _AppInitGate(),
        );
      },
    );
  }
}

/// Initializes Firebase and (on mobile) the Naver Map SDK before showing the app.
class _AppInitGate extends StatefulWidget {
  const _AppInitGate();

  @override
  State<_AppInitGate> createState() => _AppInitGateState();
}

class _AppInitGateState extends State<_AppInitGate> {
  late final Future<void> _initFuture = _initialize();

  /// Perform platform-safe async initialization here.
  Future<void> _initialize() async {
    // Initialize Firebase for all platforms
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    // Initialize Naver Map SDK only on Android/iOS
    final isMobile = !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS);
    if (isMobile) {
      await NaverMapSdk.instance.initialize(clientId: 'zmdgyvv0v3');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _initFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          // Show a lightweight splash while initializing (web-friendly)
          return Scaffold(
            backgroundColor: const Color(0xFF539DFF),
            body: const Center(
              child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
            ),
          );
        }
        if (snapshot.hasError) {
          // Show a readable error screen rather than a white page
          return Scaffold(
            appBar: AppBar(title: const Text('Initialization Error')),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Failed to initialize app services. Please check your Firebase configuration.\n\n${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        }
        // Initialization succeeded: proceed to the app's loading flow
        return const LoadingScreen();
      },
    );
  }
}
