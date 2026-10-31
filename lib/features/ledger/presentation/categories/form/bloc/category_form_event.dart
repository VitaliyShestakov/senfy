import 'package:cashify/features/ledger/domain/ledger.dart';

sealed class CategoryFormEvent {
  const CategoryFormEvent();
}

final class CategoryNameChanged extends CategoryFormEvent {
  const CategoryNameChanged(this.name);

  final String name;
}

final class CategoryTypeSelected extends CategoryFormEvent {
  const CategoryTypeSelected(this.type);

  final EntryType type;
}

final class CategoryIconSelected extends CategoryFormEvent {
  const CategoryIconSelected(this.icon);

  final CategoryIcon icon;
}

final class CategoryColorSelected extends CategoryFormEvent {
  const CategoryColorSelected(this.color);

  final int color;
}

final class CategoryFormLedgerUpdated extends CategoryFormEvent {
  const CategoryFormLedgerUpdated(this.ledger);

  final Ledger ledger;
}

final class CategorySaveRequested extends CategoryFormEvent {
  const CategorySaveRequested();
}

final class CategoryFormEffectHandled extends CategoryFormEvent {
  const CategoryFormEffectHandled(this.id);

  final int id;
}
