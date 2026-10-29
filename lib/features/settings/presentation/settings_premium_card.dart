import 'package:flutter/material.dart';

import '../../../shared/localization.dart';
import '../../../shared/ui_kit/premium_glass_button.dart';

class SettingsPremiumCard extends StatelessWidget {
  const SettingsPremiumCard({
    super.key,
    required this.isActive,
    required this.onTap,
  });

  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => AppPremiumGlassButton(
    variant: .card,
    label: context.l10n.cashifyPremium,
    subtitle: isActive
        ? context.l10n.premiumActive
        : context.l10n.moreInsightIntoYourEveryday,
    icon: isActive ? Icons.verified_rounded : Icons.diamond_outlined,
    onPressed: onTap,
  );
}
