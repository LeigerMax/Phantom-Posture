import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/notifications/notification_service.dart';
import 'core/storage/local_storage.dart';
import 'core/storage/locale_service.dart';
import 'features/dashboard/dashboard_page.dart';
import 'features/onboarding/onboarding_page.dart';
import 'features/onboarding/notification_rhythm_page.dart';
import 'features/settings/settings_page.dart';
import 'flutter_gen/gen_l10n/app_localizations.dart';

// GlobalKey pour accéder à l'état de l'application et forcer le rebuild
final GlobalKey<_PostureAppState> appKey = GlobalKey<_PostureAppState>();

void main() async {
  // Nécessaire pour utiliser les plugins avant runApp
  WidgetsFlutterBinding.ensureInitialized();

  // Initialiser le système de notifications
  await NotificationService.initialize();

  // Demander les permissions (critique sur iOS, nécessaire Android 13+)
  await NotificationService.requestPermissions();

  runApp(PostureApp(key: appKey));
}

class PostureApp extends StatefulWidget {
  const PostureApp({super.key});

  @override
  State<PostureApp> createState() => _PostureAppState();
}

class _PostureAppState extends State<PostureApp> {
  Locale? _locale;

  @override
  void initState() {
    super.initState();
    _loadLocale();
  }

  Future<void> _loadLocale() async {
    final savedLocale = await LocaleService.loadLocale();
    if (savedLocale != null) {
      setState(() {
        _locale = Locale(savedLocale);
      });
    }
  }

  // Méthode pour recharger la langue depuis le storage
  Future<void> reloadLocale() async {
    await _loadLocale();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Phantom Posture',
      debugShowCheckedModeBanner: false,

      // Localizations
      locale: _locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('fr', ''), Locale('en', '')],

      // Theme clair
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1), // Indigo moderne
          brightness: Brightness.light,
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey.shade200, width: 1),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),

      // Theme sombre
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1),
          brightness: Brightness.dark,
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey.shade800, width: 1),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),

      // Suivre le mode système automatiquement
      themeMode: ThemeMode.system,

      // Pour les tests : toujours démarrer sur l'onboarding
      // Pour la prod : utiliser _InitialRouteResolver
      home: const OnboardingPage(), // ← MODE TEST
      //home: const _InitialRouteResolver(), // ← Décommenter pour la prod
      routes: {
        '/onboarding': (_) => const OnboardingPage(),
        '/rhythm': (_) => const NotificationRhythmPage(),
        '/dashboard': (_) => const DashboardPage(),
        '/settings': (_) => const SettingsPage(),
      },
    );
  }
}

/// Widget qui détermine la route initiale selon l'état de l'onboarding
///
/// ⚠️ Désactivé pour les tests - Voir home: const OnboardingPage() ci-dessus
class _InitialRouteResolver extends StatelessWidget {
  const _InitialRouteResolver();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: LocalStorage.hasCompletedOnboarding(),
      builder: (context, snapshot) {
        // Afficher un loader pendant la vérification
        if (!snapshot.hasData) {
          return Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          );
        }

        // Rediriger vers dashboard si onboarding terminé, sinon onboarding
        final hasCompleted = snapshot.data!;

        WidgetsBinding.instance.addPostFrameCallback((_) {
          Navigator.pushReplacementNamed(
            context,
            hasCompleted ? '/dashboard' : '/onboarding',
          );
        });

        return Scaffold(
          body: Center(
            child: CircularProgressIndicator(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        );
      },
    );
  }
}
