import 'package:flutter/material.dart';

class OnboardingStep {
  final String titleKey;
  final String descriptionKey;
  final IconData icon;

  OnboardingStep({
    required this.titleKey,
    required this.descriptionKey,
    required this.icon,
  });
}
