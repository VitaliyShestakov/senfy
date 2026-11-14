import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/core/amount_input.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/amount_keypad_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

/// Input-only surface; the feature Bloc owns decimal editing and validation.
class AppAmountKeypad extends StatelessWidget {
  const AppAmountKeypad({
    super.key,
    required this.keyHeight,
    required this.fractionDigits,
    required this.enabled,
    required this.onKeyPressed,
    required this.onClear,
  });

  final double keyHeight;
  final int fractionDigits;
  final bool enabled;
  final ValueChanged<AmountInputKey> onKeyPressed;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: .min,
    children: List<Widget>.generate(7, (position) {
      if (position.isOdd) {
        return const SizedBox(height: AppAmountKeypadTokens.keypadGap);
      }
      final row = position ~/ 2;
      return SizedBox(
        height: keyHeight,
        child: Row(
          textDirection: .ltr,
          children: List<Widget>.generate(5, (slot) {
            if (slot.isOdd) {
              return const SizedBox(width: AppAmountKeypadTokens.keypadGap);
            }
            final key = AmountInputKey.values[row * 3 + slot ~/ 2];
            final canPress = enabled && (key != .decimal || fractionDigits > 0);
            final label = switch (key) {
              .backspace => context.l10n.deleteAmountDigit,
              .decimal => NumberFormat.decimalPattern(
                context.localeName,
              ).symbols.DECIMAL_SEP,
              _ => NumberFormat.decimalPattern(
                context.localeName,
              ).format(int.parse(key.character)),
            };
            final onTap = canPress ? () => onKeyPressed(key) : null;
            final onLongPress = canPress && key == .backspace ? onClear : null;
            final button = Semantics(
              label: label,
              button: true,
              enabled: canPress,
              onTap: onTap,
              onLongPress: onLongPress,
              child: Material(
                color: key == .backspace
                    ? context.colorScheme.primary.withValues(alpha: .10)
                    : context.colorScheme.surface,
                clipBehavior: .antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: .circular(AppRadii.control),
                  side: BorderSide(
                    color: context.colorScheme.outlineVariant.withValues(
                      alpha: .55,
                    ),
                  ),
                ),
                child: InkWell(
                  excludeFromSemantics: true,
                  onTap: onTap,
                  onLongPress: onLongPress,
                  child: Center(
                    child: ExcludeSemantics(
                      child: key == .backspace
                          ? Icon(
                              Icons.backspace_outlined,
                              color: context.colorScheme.onSurface.withValues(
                                alpha: canPress ? 1 : .3,
                              ),
                            )
                          : Text(
                              label,
                              style: AppAmountKeypadTokens.keyLabelFor(
                                context,
                                enabled: canPress,
                              ),
                            ),
                    ),
                  ),
                ),
              ),
            );
            return Expanded(
              child: key == .backspace
                  ? Tooltip(
                      message: context.l10n.clearAmount,
                      excludeFromSemantics: true,
                      child: button,
                    )
                  : button,
            );
          }, growable: false),
        ),
      );
    }, growable: false),
  );
}
