import 'package:dgte_degrees/app/theme/agency_look.dart';
import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/core/agency/current_agency.dart';
import 'package:dgte_degrees/core/links/link_launcher_provider.dart';
import 'package:dgte_degrees/features/catalog/data/map_stop.dart';
import 'package:dgte_degrees/features/catalog/presentation/map_hold_notification.dart';
import 'package:dgte_degrees/features/catalog/presentation/map_tiles_provider.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

/// A tour's [stops] on an OpenStreetMap map, numbered as in the list below it. One finger
/// scrolls the page past it; two fingers move and zoom the map.
class ListingMap extends ConsumerStatefulWidget {
  const ListingMap({required this.stops, super.key});

  final List<MapStop> stops;

  @override
  ConsumerState<ListingMap> createState() => _ListingMapState();
}

class _ListingMapState extends ConsumerState<ListingMap> {
  static const String _tiles = 'https://tile.openstreetmap.org/{z}/{x}/{y}.png';

  /// OpenStreetMap asks for this link wherever its map shows
  /// (https://www.openstreetmap.org/copyright).
  static final Uri _credits = Uri.parse(
    'https://www.openstreetmap.org/copyright',
  );

  /// Tells OpenStreetMap which app is asking, as its tile rules require.
  static final String _appId = currentAgency.appId;

  static const double _height = 260;

  /// One for the life of this map, which closes it when it goes.
  late final TileProvider _tileProvider = ref.read(mapTilesProvider)();

  /// The fingers on the map now.
  final Set<int> _fingers = {};

  void _fingerDown(PointerDownEvent event) {
    _fingers.add(event.pointer);
    if (_fingers.length == 2) _hold(true);
  }

  void _fingerUp(PointerEvent event) {
    _fingers.remove(event.pointer);
    if (_fingers.isEmpty) _hold(false);
  }

  void _hold(bool held) => MapHoldNotification(held: held).dispatch(context);

  /// The view that shows every stop, for a map [width] wide. A single place is shown with its
  /// surroundings; several may be a short walk apart, so they can be seen from much closer.
  MapCamera _overview(double width) {
    const options = MapOptions();
    return CameraFit.coordinates(
      coordinates: [for (final stop in widget.stops) stop.place],
      padding: const EdgeInsets.all(48),
      maxZoom: widget.stops.length == 1 ? 12 : 16,
    ).fit(
      MapCamera.initialCamera(options).withNonRotatedSize(Size(width, _height)),
    );
  }

  /// The places in the order the stops are reached, so the line goes back when the tour does.
  List<LatLng> get _path {
    final placeOf = {
      for (final stop in widget.stops)
        for (final number in stop.numbers) number: stop.place,
    };
    return [for (final n in placeOf.keys.toList()..sort()) placeOf[n]!];
  }

  @override
  Widget build(BuildContext context) {
    final stops = widget.stops;
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final map = ClipRRect(
      borderRadius: BorderRadius.circular(appCardRadius),
      child: SizedBox(
        height: _height,
        child: Listener(
          onPointerDown: _fingerDown,
          onPointerUp: _fingerUp,
          onPointerCancel: _fingerUp,
          // The first view is worked out here: left to the map, it would first load the tiles
          // of its own default place.
          child: LayoutBuilder(
            builder: (context, constraints) {
              final overview = _overview(constraints.maxWidth);
              return FlutterMap(
                options: MapOptions(
                  initialCenter: overview.center,
                  initialZoom: overview.zoom,
                  backgroundColor: AppPalette.of(context).high,
                  interactionOptions: const InteractionOptions(
                    flags:
                        InteractiveFlag.pinchMove |
                        InteractiveFlag.pinchZoom |
                        InteractiveFlag.doubleTapZoom,
                  ),
                ),
                children: [
                  Semantics(
                    label: l10n.listingMap,
                    image: true,
                    child: TileLayer(
                      urlTemplate: _tiles,
                      userAgentPackageName: _appId,
                      tileProvider: _tileProvider,
                      maxNativeZoom: 19,
                    ),
                  ),
                  if (stops.length > 1)
                    PolylineLayer(
                      polylines: [
                        Polyline(
                          points: _path,
                          color: scheme.primary,
                          strokeWidth: 3,
                        ),
                      ],
                    ),
                  // The list below says the same, with the names.
                  ExcludeSemantics(
                    child: MarkerLayer(
                      markers: [
                        for (final stop in stops)
                          Marker(
                            point: stop.place,
                            width: 28.0 + 18 * (stop.numbers.length - 1),
                            height: 28,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: scheme.primary,
                                borderRadius: BorderRadius.circular(
                                  appFieldRadius,
                                ),
                                border: Border.all(
                                  color: scheme.onPrimary,
                                  width: 2,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  stop.numbers.join(', '),
                                  maxLines: 1,
                                  textScaler: TextScaler.noScaling,
                                  style: Theme.of(context).textTheme.labelMedium
                                      ?.copyWith(color: scheme.onPrimary),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        map,
        TextButton(
          onPressed: () => ref.read(linkLauncherProvider)(_credits),
          child: Text(
            l10n.listingMapCredits,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      ],
    );
  }
}
