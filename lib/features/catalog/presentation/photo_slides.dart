import 'dart:async';

import 'package:dgte_degrees/features/catalog/presentation/listing_photo.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// [photos] one after another, each for [stay], fading from one to the next; the [placeholder]
/// without any. Fills its box. With [placeholderFirst] the first picture fades in over the
/// placeholder as soon as it is ready.
///
/// The next picture is loaded before it shows, and one that can't load is passed over. It rests
/// while it is out of sight (another tab or page on top, the app in the background), and stays
/// on what it opens with when the phone is set to less motion. A decoration: screen readers skip it.
class PhotoSlides extends StatefulWidget {
  const PhotoSlides({
    required this.photos,
    required this.placeholder,
    this.placeholderFirst = false,
    super.key,
  });

  static const Duration stay = Duration(seconds: 4);
  static const Duration _fade = Duration(milliseconds: 700);

  final List<Uri> photos;
  final Widget placeholder;
  final bool placeholderFirst;

  @override
  State<PhotoSlides> createState() => _PhotoSlidesState();
}

class _PhotoSlidesState extends State<PhotoSlides> {
  late final AppLifecycleListener _app;
  Timer? _timer;

  /// The picture showing; -1 for the placeholder that opens.
  late int _index = _first;

  /// Whether the pictures were tried since they came. The first goes in at once; when none can
  /// load, they are tried again only after a [PhotoSlides.stay].
  bool _tried = false;
  bool _inSight = true;
  bool _appShows = true;

  @override
  void initState() {
    super.initState();
    _app = AppLifecycleListener(
      onShow: () => _follow(appShows: true),
      onHide: () => _follow(appShows: false),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _follow(
      inSight:
          TickerMode.valuesOf(context).enabled &&
          !MediaQuery.disableAnimationsOf(context),
    );
  }

  @override
  void didUpdateWidget(PhotoSlides oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (listEquals(oldWidget.photos, widget.photos)) return;
    _index = _first;
    _tried = false;
    _wait();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _app.dispose();
    super.dispose();
  }

  void _follow({bool? inSight, bool? appShows}) {
    final moved = _moves;
    _inSight = inSight ?? _inSight;
    _appShows = appShows ?? _appShows;
    if (_moves != moved || _timer == null) _wait();
  }

  int get _first => widget.placeholderFirst ? -1 : 0;

  bool get _moves => _inSight && _appShows;

  /// Starts the time the picture showing has, and has the next one loaded meanwhile.
  void _wait() {
    _timer?.cancel();
    _timer = null;
    final photos = widget.photos;
    if (!_moves || _others < 1) return;
    final opens = _index < 0 && !_tried;
    _timer = Timer(opens ? Duration.zero : PhotoSlides.stay, _next);
    if (opens) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_load(photos[(_index + 1) % photos.length]));
    });
  }

  /// How many pictures there are besides the one showing.
  int get _others => widget.photos.length - (_index < 0 ? 0 : 1);

  Future<void> _next() async {
    _tried = true;
    final photos = widget.photos;
    for (var step = 1; step <= _others; step++) {
      final index = (_index + step) % photos.length;
      final loaded = await _load(photos[index]);
      if (!mounted || !listEquals(widget.photos, photos)) return;
      if (!loaded) continue;
      if (_moves) setState(() => _index = index);
      break;
    }
    _wait();
  }

  /// Whether [url] is ready to show.
  Future<bool> _load(Uri url) async {
    var loaded = true;
    await precacheImage(
      ListingPhoto.image(
        url,
        width: context.size!.width,
        pixelRatio: MediaQuery.devicePixelRatioOf(context),
      ),
      context,
      onError: (_, _) => loaded = false,
    );
    return loaded;
  }

  @override
  Widget build(BuildContext context) {
    final photo = _index < 0 ? null : widget.photos.elementAtOrNull(_index);
    return AnimatedSwitcher(
      duration: PhotoSlides._fade,
      // The one before stays whole underneath, so nothing shows through the fade.
      switchOutCurve: const Threshold(0),
      layoutBuilder: (current, before) =>
          Stack(fit: StackFit.expand, children: [...before, ?current]),
      child: ListingPhoto(
        key: ValueKey(photo),
        url: photo,
        placeholder: widget.placeholder,
      ),
    );
  }
}
