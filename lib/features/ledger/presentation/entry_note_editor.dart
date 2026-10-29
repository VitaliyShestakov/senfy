import 'package:flutter/material.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/theme/entry_editor_tokens.dart';
import '../../../shared/theme/outlined_action_tokens.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../../../shared/ui_kit/sheet_header.dart';

class EntryNoteEditor extends StatefulWidget {
  const EntryNoteEditor({super.key, required this.initialValue});

  final String initialValue;

  @override
  State<EntryNoteEditor> createState() => _EntryNoteEditorState();
}

class _EntryNoteEditorState extends State<EntryNoteEditor> {
  late final TextEditingController _note = .new(text: widget.initialValue);
  bool _returning = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _save() {
    if (!_returning) {
      _returning = true;
      Navigator.pop<String>(context, _note.text);
    }
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: .only(bottom: context.viewInsets.bottom),
    child: SafeArea(
      top: false,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .stretch,
          children: [
            AppSheetHeader(
              title: context.l10n.transactionNoteLabel,
              onClose: () => Navigator.pop(context),
              trailing: IconButton.outlined(
                tooltip: context.l10n.saveNote,
                onPressed: _save,
                style: AppOutlinedActionTokens.iconStyleFor(
                  context,
                  enabled: true,
                ),
                icon: const Icon(Icons.check_rounded),
              ),
            ),
            Padding(
              padding: const .fromLTRB(
                AppSpacing.xxl,
                0,
                AppSpacing.xxl,
                AppSpacing.xxl,
              ),
              child: AppTextField(
                controller: _note,
                autofocus: true,
                keyboardType: TextInputType.multiline,
                minLines: 3,
                maxLines: 5,
                maxLength: AppEntryEditorTokens.noteMaxLength,
                decoration: InputDecoration(
                  hintText: context.l10n.optionalFieldHint,
                  alignLabelWithHint: true,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
