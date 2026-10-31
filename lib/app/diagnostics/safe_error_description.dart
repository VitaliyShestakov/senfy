import 'package:cashify/core/failures.dart';
import 'package:flutter/services.dart';

/// Raw storage/plugin messages can contain financial data or credentials.
String safeErrorDescription(Object error) => switch (error) {
  DomainFailure() => 'DomainFailure(${error.code.name})',
  PlatformException() => 'PlatformException(${error.code})',
  _ => error.runtimeType.toString(),
};
