import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../flutter_gen/gen_l10n/app_localizations.dart';
import '../../core/storage/locale_service.dart';
import '../../core/providers/app_settings_provider.dart';
import '../../widgets/language_selector.dart';
import 'onboarding_data.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_currentIndex < onboardingSteps.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _finishOnboarding();
    }
  }

  void _skip() {
    _finishOnboarding();
  }

  void _finishOnboarding() {
    Navigator.pushReplacementNamed(context, '/rhythm');
  }

  Future<void> _changeLanguage() async {
    final currentLocale = await LocaleService.loadLocale();
    if (!mounted) return;

    final newLocale = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => LanguageSelector(currentLocale: currentLocale),
    );

    if (newLocale != null) {
      if (newLocale == 'system') {
        await LocaleService.clearLocale();
      } else {
        await LocaleService.saveLocale(newLocale);
      }
      if (mounted) {
        context.read<AppSettingsProvider>().setLocale(newLocale);
      }
    }
  }

  String _getLocalizedText(BuildContext context, String key) {
    final l10n = AppLocalizations.of(context)!;
    switch (key) {
      case 'onboardingTitle1':
        return l10n.onboardingTitle1;
      case 'onboardingDesc1':
        return l10n.onboardingDesc1;
      case 'onboardingTitle2':
        return l10n.onboardingTitle2;
      case 'onboardingDesc2':
        return l10n.onboardingDesc2;
      case 'onboardingTitle3':
        return l10n.onboardingTitle3;
      case 'onboardingDesc3':
        return l10n.onboardingDesc3;
      case 'onboardingTitle4':
        return l10n.onboardingTitle4;
      case 'onboardingDesc4':
        return l10n.onboardingDesc4;
      default:
        return key;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header avec bouton Skip
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: _changeLanguage,
                    icon: Icon(Icons.language, color: colorScheme.primary),
                    tooltip: AppLocalizations.of(context)!.chooseLanguage,
                  ),
                  if (_currentIndex < onboardingSteps.length - 1)
                    TextButton(
                      onPressed: _skip,
                      child: Text(
                        AppLocalizations.of(context)!.skip,
                        style: TextStyle(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  else
                    const SizedBox(width: 48), // Spacer to balance when Skip is hidden
                ],
              ),
            ),

            // PageView avec contenu
            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (index) => setState(() => _currentIndex = index),
                itemCount: onboardingSteps.length,
                itemBuilder: (_, index) {
                  final step = onboardingSteps[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Icône avec animation
                        TweenAnimationBuilder<double>(
                          duration: const Duration(milliseconds: 600),
                          tween: Tween(begin: 0.0, end: 1.0),
                          curve: Curves.elasticOut,
                          builder: (context, value, child) {
                            return Transform.scale(scale: value, child: child);
                          },
                          child: Container(
                            width: 140,
                            height: 140,
                            decoration: BoxDecoration(
                              color: colorScheme.primaryContainer,
                              borderRadius: BorderRadius.circular(32),
                            ),
                            alignment: Alignment.center,
                            child: Icon(
                              step.icon,
                              size: 72,
                              color: colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ),

                        const SizedBox(height: 48),

                        // Titre
                        Text(
                          _getLocalizedText(context, step.titleKey),
                          textAlign: TextAlign.center,
                          style: textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onSurface,
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Description
                        Text(
                          _getLocalizedText(context, step.descriptionKey),
                          textAlign: TextAlign.center,
                          style: textTheme.bodyLarge?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Indicateurs de page + Bouton
            Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                children: [
                  // Indicateurs de progression
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      onboardingSteps.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: _currentIndex == index ? 32 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _currentIndex == index
                              ? colorScheme.primary
                              : colorScheme.outlineVariant,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Bouton d'action
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _next,
                      child: Text(
                        _currentIndex == onboardingSteps.length - 1
                            ? AppLocalizations.of(context)!.start
                            : AppLocalizations.of(context)!.next,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
