import 'package:cashify/core/failures.dart';

/// Lets diagnostics observe handled failures without knowing feature states.
abstract interface class AppFailureState {
  DomainFailure? get error;
}
