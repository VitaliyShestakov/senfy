import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';

import 'package:material_ui/material_ui.dart';
import 'package:senfy/features/companion/domain/companion.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

abstract final class CompanionRoomTokens {
  static const aspectRatio = 4 / 3;
  static const life = Duration(seconds: 24);
  static const affection = Duration(seconds: 2);
  static const petBounds = Rect.fromLTWH(.39, .40, .32, .52);
  static const layers = <RoomSlot>[.wallpaper, .wall, .floor, .rug, .bed, .toy];
  static const bounds = <RoomSlot, Rect>{
    .wallpaper: Rect.fromLTWH(0, 0, 1, .66),
    .wall: Rect.fromLTWH(.47, .13, .30, .26),
    .floor: Rect.fromLTWH(.77, .47, .20, .37),
    .rug: Rect.fromLTWH(.23, .73, .58, .25),
    .bed: Rect.fromLTWH(.34, .65, .43, .28),
    .toy: Rect.fromLTWH(.14, .76, .16, .17),
  };
}

class CompanionRoom extends StatefulWidget {
  const CompanionRoom({
    super.key,
    required this.progress,
    this.mood = .neutral,
    this.interactive = true,
    this.showPet = true,
    this.onPet,
  });

  final CompanionProgress progress;
  final PetMood mood;
  final bool interactive;
  final bool showPet;
  final VoidCallback? onPet;

  @override
  State<CompanionRoom> createState() => _CompanionRoomState();
}

class _CompanionRoomState extends State<CompanionRoom>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _life;
  late final AnimationController _reaction;
  ScrollPosition? _position;
  Timer? _affectionTimer;
  bool _affection = false;
  double _affectionX = .39;
  PetSpecies? _preloadedSpecies;
  bool _visible = false;
  bool _resumed = true;
  bool _reduceMotion = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _life = AnimationController(
      vsync: this,
      duration: CompanionRoomTokens.life,
    );
    _reaction = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion =
        MediaQuery.disableAnimationsOf(context) ||
        !TickerMode.valuesOf(context).enabled;
    final position = Scrollable.maybeOf(context)?.position;
    if (position != _position) {
      _position?.removeListener(_updateVisibility);
      _position = position;
      _position?.addListener(_updateVisibility);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateVisibility());
    _preloadPet();
    _syncAnimation();
  }

  @override
  void didUpdateWidget(covariant CompanionRoom oldWidget) {
    super.didUpdateWidget(oldWidget);
    _preloadPet();
    _syncAnimation();
  }

  void _preloadPet() {
    if (!widget.showPet) {
      return;
    }
    final species = widget.progress.species ?? PetSpecies.cat;
    if (_preloadedSpecies == species) {
      return;
    }
    _preloadedSpecies = species;
    for (final mood in PetMood.values) {
      unawaited(
        precacheImage(
          ResizeImage(
            AssetImage('assets/companion/${species.code}_${mood.code}.png'),
            width: 768,
          ),
          context,
        ),
      );
    }
    unawaited(
      precacheImage(
        ResizeImage(
          AssetImage('assets/companion/${species.code}_blink.png'),
          width: 768,
        ),
        context,
      ),
    );
    for (final frame in <int>[1, 2]) {
      unawaited(
        precacheImage(
          ResizeImage(
            AssetImage(
              'assets/companion/${species.code}_walk_clean_$frame.png',
            ),
            width: 768,
          ),
          context,
        ),
      );
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _resumed = state == .resumed;
    _syncAnimation();
  }

  void _updateVisibility() {
    if (!mounted) {
      return;
    }
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return;
    }
    final origin = box.localToGlobal(Offset.zero);
    final viewport = Offset.zero & context.screenSize;
    _visible = viewport.overlaps(origin & box.size);
    _syncAnimation();
  }

  void _syncAnimation() {
    if (widget.showPet && !_reduceMotion && _visible && _resumed) {
      if (!_life.isAnimating && !_affection) {
        _life.repeat();
      }
    } else {
      _life.stop();
      _reaction.stop();
    }
  }

  void _pet() {
    _affectionTimer?.cancel();
    if (!_affection) {
      _affectionX = _PetMotion.at(
        _reduceMotion ? 0 : _life.value * 24,
        widget.interactive,
      ).x;
    }
    setState(() => _affection = true);
    _life.stop();
    if (!_reduceMotion && _resumed && _visible) {
      _reaction.forward(from: 0);
    }
    unawaited(HapticFeedback.selectionClick());
    widget.onPet?.call();
    _affectionTimer = Timer(CompanionRoomTokens.affection, () {
      if (mounted) {
        setState(() => _affection = false);
        _syncAnimation();
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _position?.removeListener(_updateVisibility);
    _affectionTimer?.cancel();
    _life.dispose();
    _reaction.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.showPet) {
      return ClipRRect(
        borderRadius: .circular(AppRadii.card),
        child: AspectRatio(
          aspectRatio: CompanionRoomTokens.aspectRatio,
          child: _RoomBackdrop(progress: widget.progress),
        ),
      );
    }
    final species = widget.progress.species ?? .cat;
    return ClipRRect(
      borderRadius: .circular(AppRadii.card),
      child: AspectRatio(
        aspectRatio: CompanionRoomTokens.aspectRatio,
        child: LayoutBuilder(
          builder: (context, constraints) => AnimatedBuilder(
            animation: Listenable.merge([_life, _reaction]),
            child: _RoomBackdrop(progress: widget.progress),
            builder: (context, backdrop) {
              final seconds = _reduceMotion ? 0.0 : _life.value * 24;
              final motion = _affection
                  ? _PetMotion(_affectionX)
                  : _PetMotion.at(seconds, widget.interactive);
              final blink = seconds % 4.1 > 3.94;
              final mood = _affection
                  ? PetMood.joyful
                  : widget.mood == .calm
                  ? PetMood.neutral
                  : widget.mood;
              final frame = (seconds / .22).floor() % 2 + 1;
              final asset = motion.walking
                  ? '${species.code}_walk_clean_$frame'
                  : blink && !_affection
                  ? '${species.code}_blink'
                  : '${species.code}_${mood.code}';
              final jump = _affection && !_reduceMotion
                  ? math.sin(_reaction.value * math.pi) * 12
                  : 0.0;
              final breath = _reduceMotion
                  ? 1.0
                  : 1 + math.sin(seconds * 2.5) * .012;
              final bounds = motion.walking
                  ? Rect.fromLTWH(motion.x - .04, .55, .40, .36)
                  : Rect.fromLTWH(motion.x, .40, .32, .52);
              return Stack(
                fit: .expand,
                children: [
                  backdrop!,
                  Positioned(
                    left: bounds.left * constraints.maxWidth,
                    top:
                        bounds.top * constraints.maxHeight -
                        jump -
                        (motion.walking ? math.sin(seconds * 14).abs() * 2 : 0),
                    width: bounds.width * constraints.maxWidth,
                    height: bounds.height * constraints.maxHeight,
                    child: Semantics(
                      button: widget.interactive,
                      label: widget.progress.name.isEmpty
                          ? context.l10n.companionSpecies(species.code)
                          : widget.progress.name,
                      hint: widget.interactive
                          ? context.l10n.companionPet
                          : null,
                      onTap: widget.interactive ? _pet : null,
                      child: GestureDetector(
                        excludeFromSemantics: true,
                        behavior: .opaque,
                        onTap: widget.interactive ? _pet : null,
                        onLongPress: widget.interactive ? _pet : null,
                        child: Transform(
                          alignment: .bottomCenter,
                          transform: Matrix4.diagonal3Values(
                            motion.left ? -breath : breath,
                            breath,
                            1,
                          ),
                          child: Image.asset(
                            'assets/companion/$asset.png',
                            cacheWidth: 768,
                            gaplessPlayback: true,
                            excludeFromSemantics: true,
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (_affection) ...[
                    Positioned(
                      left:
                          (motion.x - .10).clamp(.02, .55) *
                          constraints.maxWidth,
                      top: constraints.maxHeight * .27,
                      child: IgnorePointer(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: context.colorScheme.surface,
                            borderRadius: .circular(AppRadii.card),
                          ),
                          child: Padding(
                            padding: const .symmetric(
                              horizontal: AppSpacing.md,
                              vertical: AppSpacing.sm,
                            ),
                            child: Text(
                              context.l10n.companionPetReaction(species.code),
                            ),
                          ),
                        ),
                      ),
                    ),
                    ...List<Widget>.generate(
                      3,
                      (index) => Positioned(
                        left:
                            (motion.x + .04 + index * .10) *
                            constraints.maxWidth,
                        top:
                            constraints.maxHeight *
                                (.38 -
                                    (_reduceMotion
                                        ? 0
                                        : _reaction.value * .10)) +
                            (index.isEven ? 0 : 8),
                        child: IgnorePointer(
                          child: Icon(
                            Icons.favorite_rounded,
                            color: context.colors.expense,
                            size: 16 + index * 3.0,
                          ),
                        ),
                      ),
                      growable: false,
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _PetMotion {
  const _PetMotion(this.x, {this.walking = false, this.left = false});

  factory _PetMotion.at(double seconds, bool wander) {
    if (!wander) {
      return const _PetMotion(.39);
    }
    if (seconds < 4) {
      return const _PetMotion(.39);
    }
    if (seconds < 7) {
      return _PetMotion(
        .39 - (seconds - 4) / 3 * .25,
        walking: true,
        left: true,
      );
    }
    if (seconds < 11) {
      return const _PetMotion(.14);
    }
    if (seconds < 16) {
      return _PetMotion(.14 + (seconds - 11) / 5 * .50, walking: true);
    }
    if (seconds < 20) {
      return const _PetMotion(.64);
    }
    if (seconds < 23) {
      return _PetMotion(
        .64 - (seconds - 20) / 3 * .25,
        walking: true,
        left: true,
      );
    }
    return const _PetMotion(.39);
  }

  final double x;
  final bool walking;
  final bool left;
}

class _RoomBackdrop extends StatelessWidget {
  const _RoomBackdrop({required this.progress});

  final CompanionProgress progress;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: LayoutBuilder(
      builder: (context, constraints) => Stack(
        fit: .expand,
        children: [
          Image.asset(
            'assets/companion/room.png',
            fit: .fill,
            cacheWidth: 1440,
          ),
          ...List<Widget>.generate(CompanionRoomTokens.layers.length, (index) {
            final slot = CompanionRoomTokens.layers[index];
            final item = progress.room[slot];
            final bounds = CompanionRoomTokens.bounds[slot]!;
            return Positioned(
              left: bounds.left * constraints.maxWidth,
              top: bounds.top * constraints.maxHeight,
              width: bounds.width * constraints.maxWidth,
              height: bounds.height * constraints.maxHeight,
              child: item == null
                  ? const SizedBox.shrink()
                  : Image.asset(
                      'assets/companion/${item.code}.png',
                      cacheWidth: slot == .wallpaper ? 1440 : 640,
                      fit: slot == .wallpaper ? .cover : .contain,
                    ),
            );
          }, growable: false),
        ],
      ),
    ),
  );
}
