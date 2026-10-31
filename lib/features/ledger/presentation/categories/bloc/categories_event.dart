import 'package:cashify/features/ledger/domain/ledger.dart';

sealed class CategoriesEvent {
  const CategoriesEvent();
}

final class CategoriesTypeSelected extends CategoriesEvent {
  const CategoriesTypeSelected(this.type);

  final EntryType type;
}

final class CategoriesLedgerUpdated extends CategoriesEvent {
  const CategoriesLedgerUpdated(this.ledger);

  final Ledger ledger;
}

final class CategoryArchiveToggled extends CategoriesEvent {
  const CategoryArchiveToggled(this.category);

  final Category category;
}

final class CategoriesEffectHandled extends CategoriesEvent {
  const CategoriesEffectHandled(this.id);

  final int id;
}
