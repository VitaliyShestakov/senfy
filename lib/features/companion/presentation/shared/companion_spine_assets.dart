import 'package:spine_flutter/spine_flutter.dart' as spine;

/// One runtime initialization shared by the shell cat and the isolated demo.
abstract final class CompanionSpineAssets {
  static Future<void>? _runtime;

  static Future<spine.SkeletonDrawableFlutter> load({
    required String atlas,
    required String skeleton,
  }) async {
    try {
      await (_runtime ??= spine.initSpineFlutter());
    } catch (_) {
      _runtime = null;
      rethrow;
    }
    final textures = await spine.AtlasFlutter.fromAsset(atlas);
    try {
      final data = await spine.SkeletonDataFlutter.fromAsset(
        textures,
        skeleton,
      );
      return spine.SkeletonDrawableFlutter(textures, data, true);
    } catch (_) {
      textures.dispose();
      rethrow;
    }
  }
}
