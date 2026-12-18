import 'package:flutter/foundation.dart';

/// Where the app can be installed. A null link means the app is not in that store yet: the
/// landing page then says "coming soon" and the button opens nothing.
@immutable
class StoreLinks {
  const StoreLinks({this.googlePlay, this.appStore});

  final Uri? googlePlay;
  final Uri? appStore;
}
