import 'package:senfy/features/companion/domain/companion.dart';

sealed class RoomEvent {
  const RoomEvent();
}

final class RoomItemPreviewed extends RoomEvent {
  const RoomItemPreviewed(this.item);

  final RoomItem item;
}

final class RoomItemEquipped extends RoomEvent {
  const RoomItemEquipped();
}

final class RoomProgressObserved extends RoomEvent {
  const RoomProgressObserved(this.progress);

  final CompanionProgress progress;
}

final class RoomSlotCleared extends RoomEvent {
  const RoomSlotCleared(this.slot);

  final RoomSlot slot;
}
