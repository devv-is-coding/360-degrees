import 'dart:math' as math;

/// The colours around the agency's own two, in one mode (light or dark): what
/// `lib/app/theme/app_palette.dart` calls them, as `#RRGGBB`.
class AgencyColors {
  const AgencyColors({required this.single, required this.pairs});

  /// The names of the single colours, and of the two-colour gradients.
  static const List<String> singles = [
    'paper',
    'lowest',
    'card',
    'high',
    'highest',
    'outline',
    'ink',
    'muted',
    'gold',
    'ring',
    'line',
    'mist',
    'mustard',
    'teal',
    'wheat',
  ];
  static const List<String> gradients = ['sun', 'sea', 'grove'];

  final Map<String, String> single;
  final Map<String, List<String>> pairs;

  /// Which of these colours could not be read, in the words of [mode]'s settings.
  List<String> unreadable(String mode) => [
    for (final surface in ['paper', 'lowest', 'card', 'high', 'mist'])
      for (final (text, needed) in [('ink', 7.0), ('muted', 4.5)])
        ?_tooFaint(mode, text, surface, needed),
    ?_tooFaint(mode, 'gold', 'paper', 4.5),
    ?_tooFaint(mode, 'outline', 'paper', 3),
  ];

  String? _tooFaint(String mode, String text, String surface, double needed) {
    final ratio = contrast(single[text]!, single[surface]!);
    return ratio >= needed
        ? null
        : 'colors.$mode.$text is too close to $surface to read: contrast '
              '${ratio.toStringAsFixed(1)}, at least $needed is needed';
  }

  /// The WCAG contrast between two `#RRGGBB` colours, from 1 to 21.
  static double contrast(String a, String b) {
    final la = _luminance(a);
    final lb = _luminance(b);
    return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
  }

  static double _luminance(String color) {
    double channel(int at) {
      final value = int.parse(color.substring(at, at + 2), radix: 16) / 255;
      return value <= 0.03928
          ? value / 12.92
          : math.pow((value + 0.055) / 1.055, 2.4).toDouble();
    }

    return 0.2126 * channel(1) + 0.7152 * channel(3) + 0.0722 * channel(5);
  }
}
