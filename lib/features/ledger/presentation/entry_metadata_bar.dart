import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart';
import 'package:intl/intl.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/theme/entry_metadata_tokens.dart';
import '../../../shared/theme/floating_glass_tokens.dart';

class EntryMetadataBar extends StatelessWidget {
  const EntryMetadataBar({
    super.key,
    required this.date,
    required this.note,
    required this.enabled,
    required this.onDate,
    required this.onNote,
  });

  final DateTime date;
  final String note;
  final bool enabled;
  final VoidCallback onDate;
  final VoidCallback onNote;

  @override
  Widget build(BuildContext context) {
    final dateLabel = date.year == DateTime.now().year
        ? DateFormat.MMMd(context.localeName).format(date)
        : DateFormat.yMd(context.localeName).format(date);
    final fullDate = DateFormat.yMMMMd(context.localeName).format(date);
    final preview = note.replaceAll(RegExp(r'\s+'), ' ').trim();
    final hasNote = preview.isNotEmpty;
    final noteLabel = hasNote ? preview : context.l10n.addTransactionNote;
    final body = Material(
      color: AppFloatingGlassTokens.overlayFor(context),
      borderRadius: AppEntryMetadataTokens.radius,
      clipBehavior: .antiAlias,
      child: SizedBox(
        height: AppEntryMetadataTokens.heightFor(context),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final dateStyle = AppEntryMetadataTokens.labelFor(
              context,
              enabled: enabled,
              isDate: true,
            );
            final measure = TextPainter(
              text: TextSpan(text: dateLabel, style: dateStyle),
              textDirection: Directionality.of(context),
              textScaler: context.textScaler,
              locale: context.locale,
              maxLines: 1,
            )..layout();
            final dateWidth =
                (measure.width +
                        AppEntryMetadataTokens.iconSize +
                        AppSpacing.sm +
                        AppEntryMetadataTokens.padding.horizontal)
                    .clamp(
                      constraints.maxWidth * .4,
                      constraints.maxWidth * .52,
                    );
            measure.dispose();
            return Row(
              crossAxisAlignment: .stretch,
              children: [
                SizedBox(
                  width: dateWidth,
                  child: _MetadataAction(
                    label: dateLabel,
                    semanticLabel: '${context.l10n.date}: $fullDate',
                    enabled: enabled,
                    onTap: onDate,
                    style: dateStyle,
                    icon: Icon(
                      Icons.calendar_today_outlined,
                      size: AppEntryMetadataTokens.iconSize,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                VerticalDivider(
                  width: 1,
                  thickness: 1,
                  indent: AppEntryMetadataTokens.dividerInset,
                  endIndent: AppEntryMetadataTokens.dividerInset,
                  color: context.colorScheme.outlineVariant,
                ),
                Expanded(
                  child: _MetadataAction(
                    label: noteLabel,
                    semanticLabel: hasNote
                        ? '${context.l10n.transactionNoteLabel}: $note'
                        : context.l10n.addTransactionNote,
                    enabled: enabled,
                    onTap: onNote,
                    style: AppEntryMetadataTokens.labelFor(
                      context,
                      enabled: enabled,
                      isDate: false,
                      placeholder: !hasNote,
                    ),
                    icon: _NoteIcon(hasNote: hasNote, enabled: enabled),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
    return DecoratedBox(
      position: .foreground,
      decoration: BoxDecoration(
        borderRadius: AppEntryMetadataTokens.radius,
        border: Border.fromBorderSide(
          AppFloatingGlassTokens.outlineFor(context),
        ),
      ),
      child: MediaQuery.highContrastOf(context)
          ? body
          : GlassSurface(
              borderRadius: AppEntryMetadataTokens.radius,
              finish: AppFloatingGlassTokens.finishFor(context),
              child: body,
            ),
    );
  }
}

class _MetadataAction extends StatelessWidget {
  const _MetadataAction({
    required this.label,
    required this.semanticLabel,
    required this.icon,
    required this.style,
    required this.enabled,
    required this.onTap,
  });

  final String label;
  final String semanticLabel;
  final Widget icon;
  final TextStyle style;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    label: semanticLabel,
    button: true,
    enabled: enabled,
    onTap: enabled ? onTap : null,
    child: Tooltip(
      message: semanticLabel,
      excludeFromSemantics: true,
      child: InkWell(
        excludeFromSemantics: true,
        onTap: enabled ? onTap : null,
        child: ExcludeSemantics(
          child: Padding(
            padding: AppEntryMetadataTokens.padding,
            child: Row(
              children: [
                icon,
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: .ellipsis,
                    style: style,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class _NoteIcon extends StatelessWidget {
  const _NoteIcon({required this.hasNote, required this.enabled});

  final bool hasNote;
  final bool enabled;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: AppEntryMetadataTokens.iconSize,
    child: Stack(
      clipBehavior: .none,
      children: [
        Icon(
          Icons.chat_bubble_outline_rounded,
          size: AppEntryMetadataTokens.iconSize,
          color: context.colorScheme.onSurfaceVariant,
        ),
        if (!hasNote)
          PositionedDirectional(
            top: -2,
            end: -2,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: context.colorScheme.surface,
                shape: .circle,
              ),
              child: SizedBox.square(
                dimension: AppEntryMetadataTokens.plusBackgroundSize,
                child: Icon(
                  Icons.add_rounded,
                  size: AppEntryMetadataTokens.plusSize,
                  color: enabled
                      ? context.colorScheme.primary
                      : context.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
      ],
    ),
  );
}
