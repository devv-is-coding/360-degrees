import 'dart:async';

import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/core/app_config/branding.dart';
import 'package:dgte_degrees/features/intro/data/intro_models.dart';
import 'package:dgte_degrees/features/intro/data/intro_preload.dart';
import 'package:dgte_degrees/features/intro/domain/boat_parts.dart';
import 'package:dgte_degrees/features/intro/domain/intro_moment.dart';
import 'package:dgte_degrees/features/intro/presentation/intro_brand.dart';
import 'package:dgte_degrees/features/intro/presentation/intro_scene_painter.dart';
import 'package:dgte_degrees/features/intro/presentation/mesh_renderer.dart';
import 'package:dgte_degrees/features/intro/presentation/seaside_town.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Plays the opening animation over [child], the app, which gets ready underneath and is there
/// when the animation fades. A tap skips it. It never holds the app up: it doesn't play when
/// the phone asks for less motion, or when [preload] is null, fails, or takes longer than
/// [patience].
class IntroOverlay extends StatefulWidget {
  const IntroOverlay({
    required this.preload,
    required this.branding,
    required this.child,
    super.key,
  });

  /// How long to wait for the models. They load while the app starts, so they are usually
  /// there before the first frame.
  static const Duration patience = Duration(milliseconds: 800);

  final IntroPreload? preload;
  final Branding branding;
  final Widget child;

  @override
  State<IntroOverlay> createState() => _IntroOverlayState();
}

class _IntroOverlayState extends State<IntroOverlay>
    with TickerProviderStateMixin {
  late final AnimationController _scene = AnimationController(
    vsync: this,
    duration: IntroMoment.length,
  )..addStatusListener(_onSceneStatus);

  /// Uncovers the app, at the end or when the animation is skipped. The scene plays on under it.
  late final AnimationController _leaving = AnimationController(
    vsync: this,
    duration: IntroMoment.leaving,
  );

  late final Animation<double> _shown = ReverseAnimation(_leaving);
  late final Animation<double> _nearer = _leaving.drive(
    Tween(begin: 1.0, end: 1.12).chain(CurveTween(curve: Curves.easeIn)),
  );
  late final Animation<double> _logo = _part((now) => now.logo);
  late final Animation<double> _logoScale = _part((now) => now.logoScale);
  late final Animation<double> _name = _part((now) => now.name);

  late final Future<IntroModels>? _loading = widget.preload?.take();
  IntroModels? _models;
  MeshRenderer? _airplane;
  MeshRenderer? _boat;
  SeasideTown? _town;
  Timer? _patience;

  /// Whether the app is drawn yet, and whether the animation is over.
  bool _appShows = false;
  late bool _over = _loading == null;

  @override
  void initState() {
    super.initState();
    final loading = _loading;
    if (loading == null) return;
    // Counted from the first frame: on a slow phone that frame alone can take this long, and
    // the models are often there right after it.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_over && _models == null) {
        _patience = Timer(IntroOverlay.patience, _finish);
      }
    });
    unawaited(loading.then(_play, onError: (Object _) => _finish()));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_over && MediaQuery.disableAnimationsOf(context)) _letGo();
  }

  static IntroMoment _momentAt(double share) =>
      IntroMoment.at(IntroMoment.length * share);

  Animation<double> _part(double Function(IntroMoment now) read) =>
      _scene.drive(Animatable.fromCallback((t) => read(_momentAt(t))));

  void _play(IntroModels models) {
    if (!mounted || _over) {
      models.dispose();
      return;
    }
    _patience?.cancel();
    setState(() {
      _models = models;
      _airplane = MeshRenderer(models.airplane, texture: models.texture);
      _boat = MeshRenderer(
        models.boat,
        staysDry: BoatParts.staysDry,
        layerOf: BoatParts.layerOf,
      );
    });
    unawaited(_scene.forward());
  }

  void _onSceneStatus(AnimationStatus status) {
    if (status.isCompleted) unawaited(_leave());
  }

  void _skip() {
    if (_models != null) unawaited(_leave());
  }

  Future<void> _leave() async {
    if (_appShows) return;
    setState(() => _appShows = true);
    await _leaving.forward().orCancel.catchError((Object _) {});
    if (mounted) _finish();
  }

  /// Shows the app alone, and frees what the animation used.
  void _finish() {
    if (_over) return;
    setState(_letGo);
  }

  void _letGo() {
    _over = true;
    _patience?.cancel();
    _scene.stop();
    _freeModels();
  }

  void _freeModels() {
    _airplane?.dispose();
    _boat?.dispose();
    _town?.dispose();
    _models?.dispose();
    _airplane = null;
    _boat = null;
    _town = null;
    _models = null;
  }

  @override
  void dispose() {
    _over = true;
    _patience?.cancel();
    _scene.dispose();
    _leaving.dispose();
    _freeModels();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // No animation this launch: the app as it always was.
    if (_loading == null) return widget.child;
    return Stack(
      fit: StackFit.expand,
      children: [
        // Built and loading all along, but not drawn under the animation.
        Offstage(offstage: !_over && !_appShows, child: widget.child),
        if (!_over) _buildIntro(context),
      ],
    );
  }

  /// The town in the colours of the theme, which may still change while the app starts.
  SeasideTown? _townFor(AppPalette palette) {
    if (_models == null) return null;
    final town = _town;
    if (town != null && town.palette == palette) return town;
    town?.dispose();
    return _town = SeasideTown(palette);
  }

  Widget _buildIntro(BuildContext context) {
    final palette = AppPalette.of(context);
    return BlockSemantics(
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value:
            Theme.of(context).appBarTheme.systemOverlayStyle ??
            const SystemUiOverlayStyle(),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          excludeFromSemantics: true,
          onTap: _skip,
          child: FadeTransition(
            opacity: _shown,
            child: Material(
              type: MaterialType.transparency,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ScaleTransition(
                    scale: _nearer,
                    alignment: const Alignment(0, -0.3),
                    child: RepaintBoundary(
                      child: CustomPaint(
                        painter: IntroScenePainter(
                          moment: () => _momentAt(_scene.value),
                          airplane: _airplane,
                          boat: _boat,
                          town: _townFor(palette),
                          palette: palette,
                          repaint: _scene,
                        ),
                      ),
                    ),
                  ),
                  IntroBrand(
                    branding: widget.branding,
                    logo: _logo,
                    logoScale: _logoScale,
                    name: _name,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
