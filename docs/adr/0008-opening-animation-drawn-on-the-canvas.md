# Opening animation drawn in 3D on Flutter's own canvas

The opening animation shows two real 3D models (an airplane of 1,772 triangles, a boat of 1,060), lit and moving through a small model town. The app reads the `.glb` files itself and, for each frame, places, lights and sorts their triangles in Dart and draws them with `Canvas.drawVertices`. It uses no 3D package.

The camera looks down at a slant with no vanishing point, always from the same side, and only moves along. So the town (`presentation/seaside_town.dart`), which is made in code from the agency's palette, is lit and put in order once and then moved as one picture: only the two models are worked out again for each frame.

It plays while the app starts, on old phones as well as new ones, so it must be on screen from the first frame and must never fail or slow the start. At this size the drawing is a small part of a frame, and it works wherever Flutter draws.

## Considered Options

- **A viewer in a web view** (`model_viewer_plus`, `flutter_3d_controller`): full glTF support, but it starts a browser engine at every launch, which takes longer than the scene it would show, and the town, the boat and the airplane could not share one camera move.
- **A native or GPU engine** (Filament through `thermion_flutter`, or `flutter_scene`): real materials and a depth buffer, for much larger models, but it adds native code to the app or needs parts of Flutter that are still experimental.

## Consequences

- Triangles are sorted by distance, with no depth buffer: parts of a model that pass through each other can be drawn in the wrong order. These two models don't suffer from it; another model has to be checked by eye.
- The camera can't turn: that would need the town worked out for each frame too.
- The reader knows only what these two files use (`lib/features/intro/data/glb_parser.dart`) and refuses the rest.
- It is meant for a few thousand triangles. For larger models, or 3D elsewhere in the app, choose an engine instead.
