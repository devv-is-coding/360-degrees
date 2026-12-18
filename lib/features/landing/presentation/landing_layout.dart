/// The landing page's layout measures, shared by its sections.
abstract final class LandingLayout {
  /// The widest the content grows; wider windows get wider margins.
  static const double maxContentWidth = 1200;

  /// Below this width the page uses its phone layout.
  static const double compactWidth = 600;

  /// Space between the window's edge and the content.
  static double gutter(double windowWidth) =>
      windowWidth < compactWidth ? 20 : 32;

  /// Space above and below a section's content.
  static double sectionPadding(double windowWidth) =>
      windowWidth < compactWidth ? 56 : 88;
}
