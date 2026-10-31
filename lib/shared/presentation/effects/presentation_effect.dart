import 'package:cashify/core/failures.dart';
import 'package:cashify/shared/feedback/ui_notice.dart';

/// Feature libraries extend this base with their own presentation effects.
abstract base class PresentationEffect {
  const PresentationEffect(this.id);

  final int id;
}

final class NoticeEffect extends PresentationEffect {
  const NoticeEffect(super.id, this.notice);

  final UiNotice notice;
}

final class FailureEffect extends PresentationEffect {
  const FailureEffect(super.id, this.failure);

  final DomainFailure failure;
}

final class CloseFormEffect extends PresentationEffect {
  const CloseFormEffect(super.id);
}

DomainFailure presentationFailure(Object error) =>
    error is DomainFailure ? error : const DomainFailure(.storage);
