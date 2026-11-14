import 'package:senfy/features/companion/domain/companion.dart';

enum RoomFailure { premiumRequired, unavailable, storage }

class RoomState {
  const RoomState({
    required this.progress,
    this.preview,
    this.saving = false,
    this.failure,
  });

  final CompanionProgress progress;
  final RoomItem? preview;
  final bool saving;
  final RoomFailure? failure;

  CompanionProgress get previewProgress {
    final item = preview;
    if (item == null) {
      return progress;
    }
    return progress.copyWith(
      room: <RoomSlot, RoomItem>{...progress.room, item.slot: item},
    );
  }
}
