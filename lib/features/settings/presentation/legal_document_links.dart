import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../shared/localization.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../../../shared/ui_kit/notice_snack_bar.dart';
import '../domain/settings_information.dart';
import 'legal_document_screen.dart';

Future<void> openLegalDocument(
  BuildContext context,
  SettingsLink document,
) async {
  final information = context.read<SettingsInformation>();
  if (!information.isConfigured(document)) {
    final locale = context.locale;
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (routeContext) => Localizations.override(
          context: routeContext,
          locale: locale,
          child: LegalDocumentScreen(document: document),
        ),
      ),
    );
    return;
  }
  final opened = await information.openLink(document);
  if (context.mounted && !opened) {
    showAppNoticeSnackBar(
      context,
      context.l10n.externalLinkUnavailable,
      icon: Icons.error_outline_rounded,
    );
  }
}

class AppLegalDocumentLinks extends StatefulWidget {
  const AppLegalDocumentLinks({
    super.key,
    this.enabled = true,
    this.onRestore,
    this.buttonStyle,
  });

  final bool enabled;
  final VoidCallback? onRestore;
  final ButtonStyle? buttonStyle;

  @override
  State<AppLegalDocumentLinks> createState() => _AppLegalDocumentLinksState();
}

class _AppLegalDocumentLinksState extends State<AppLegalDocumentLinks> {
  bool _opening = false;

  Future<void> _open(SettingsLink document) async {
    if (_opening || !widget.enabled) {
      return;
    }
    setState(() => _opening = true);
    try {
      await openLegalDocument(context, document);
    } finally {
      if (mounted) {
        setState(() => _opening = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) => Wrap(
    alignment: .center,
    children: [
      if (widget.onRestore case final restore?)
        AppTextButton(
          style: widget.buttonStyle,
          onPressed: widget.enabled && !_opening ? restore : null,
          child: Text(context.l10n.restorePurchases),
        ),
      AppTextButton(
        style: widget.buttonStyle,
        onPressed: widget.enabled && !_opening
            ? () => _open(.privacyPolicy)
            : null,
        child: Text(context.l10n.privacyPolicy),
      ),
      AppTextButton(
        style: widget.buttonStyle,
        onPressed: widget.enabled && !_opening
            ? () => _open(.termsOfUse)
            : null,
        child: Text(context.l10n.termsOfUse),
      ),
    ],
  );
}
