import 'package:flutter/foundation.dart';
import 'package:senfy/core/app_environment.dart';

class ReviewAccessConfiguration {
  const ReviewAccessConfiguration({
    required this.environment,
    this.code = '',
    this.supported = false,
  });

  factory ReviewAccessConfiguration.fromBuildSettings({
    required AppEnvironment environment,
    required String code,
  }) => .new(
    environment: environment,
    code: code,
    supported: !kIsWeb && defaultTargetPlatform == .android,
  );

  final AppEnvironment environment;
  final String code;
  final bool supported;

  bool get enabled => supported && code.isNotEmpty && code.trim() == code;

  bool accepts(String input) => enabled && input.trim() == code;
}
