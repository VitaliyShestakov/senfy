import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/features/ledger/presentation/entries/bloc/entry_bloc.dart';
import 'package:senfy/features/ledger/presentation/shared/category_selection_sheet.dart';

class EntryCategorySelectionSheet extends StatelessWidget {
  const EntryCategorySelectionSheet({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<EntryBloc, EntryState>(
    builder: (context, state) => CategorySelectionSheet(
      categories: state.categories,
      selectedId: state.categoryId,
    ),
  );
}
