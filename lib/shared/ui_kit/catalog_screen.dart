import 'package:cashify/core/money.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/formatting/formatters.dart';
import 'package:cashify/shared/localization/language_labels.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:cashify/shared/ui_kit/buttons/app_secondary_button.dart';
import 'package:cashify/shared/ui_kit/feedback/app_empty_state.dart';
import 'package:cashify/shared/ui_kit/feedback/app_loading.dart';
import 'package:cashify/shared/ui_kit/feedback/premium_badge.dart';
import 'package:cashify/shared/ui_kit/inputs/app_text_field.dart';
import 'package:cashify/shared/ui_kit/layout/app_card.dart';
import 'package:cashify/shared/ui_kit/layout/app_money_text.dart';
import 'package:cashify/shared/ui_kit/layout/app_section_title.dart';
import 'package:cashify/shared/ui_kit/layout/tinted_icon.dart';
import 'package:cashify/shared/ui_kit/selection/settings_tile.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class UiKitCatalogScreen extends StatelessWidget {
  const UiKitCatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!kDebugMode) {
      return const SizedBox.shrink();
    }
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.uiKit)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSizes.sheetWidth),
          child: ListView(
            padding: AppSpacing.page,
            children: [
              Text(
                context.l10n.uiKitDescription,
                style: context.textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.xxl),
              Wrap(
                spacing: AppSpacing.lg,
                runSpacing: AppSpacing.lg,
                children: [
                  AppPremiumBadge(isActive: false, onPressed: () {}),
                  AppPremiumBadge(isActive: true, onPressed: () {}),
                ],
              ),
              const SizedBox(height: AppSpacing.xxl),
              AppCard(
                border: BorderSide(color: context.colors.premiumOutline),
                shadows: AppShadows.premium(context.colors.premiumShadow),
                child: Row(
                  children: [
                    Icon(
                      Icons.workspace_premium_rounded,
                      color: context.colors.premium,
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Text(
                        context.l10n.cashifyPremium,
                        style: context.textTheme.titleLarge?.copyWith(
                          color: context.colors.premium,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              AppSectionTitle(context.l10n.preferences),
              AppSettingsGroup(
                items: [
                  AppSettingsItem(
                    icon: Icons.translate,
                    title: context.l10n.language,
                    subtitle: context.appLanguage.label(context.l10n),
                    onTap: () {},
                  ),
                  AppSettingsItem(
                    icon: Icons.brightness_6_outlined,
                    title: context.l10n.appearance,
                    subtitle: context.isDark
                        ? context.l10n.dark
                        : context.l10n.light,
                    onTap: () {},
                  ),
                  AppSettingsItem(
                    icon: Icons.payments_outlined,
                    title: context.l10n.currency,
                    subtitle: Currency.usd.code,
                    onTap: () {},
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxl),
              AppCard(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      context.l10n.cashifyPremium,
                      style: context.textTheme.titleLarge,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    AppMoneyText(
                      Currency.usd.format(1245000, context.localeName),
                      style: context.textTheme.headlineLarge,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Wrap(
                      spacing: AppSpacing.md,
                      children: [
                        AppTintedIcon(
                          icon: Icons.south_west,
                          color: context.colors.income,
                        ),
                        AppTintedIcon(
                          icon: Icons.north_east,
                          color: context.colors.expense,
                        ),
                        AppTintedIcon(
                          icon: Icons.warning_amber,
                          color: context.colors.warning,
                        ),
                        AppTintedIcon(
                          icon: Icons.auto_awesome,
                          color: context.colors.premium,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    AppPrimaryButton(
                      onPressed: () {},
                      child: Text(context.l10n.primaryAction),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    AppSecondaryButton(
                      onPressed: () {},
                      child: Text(context.l10n.secondaryAction),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    AppTextField(
                      decoration: InputDecoration(
                        labelText: context.l10n.inputExample,
                      ),
                    ),
                  ],
                ),
              ),
              AppSectionTitle(context.l10n.noPreviousAmount),
              AppEmptyState(
                title: context.l10n.nothingHereYet,
                message: context.l10n.tryAnotherPeriodOrFilterOrAdd,
              ),
              const SizedBox(height: AppSpacing.xxl),
              const SizedBox(height: 60, child: AppLoading()),
            ],
          ),
        ),
      ),
    );
  }
}
