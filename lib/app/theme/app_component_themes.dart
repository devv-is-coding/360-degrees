import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// The corner radius of cards, sheets and photos.
const double appCardRadius = 20;

/// The corner radius of text fields.
const double appFieldRadius = 14;

/// Gives [base] the shape of the app's components: bold headings, pill buttons, filled fields with their
/// label always visible, flat surfaces told apart by colour and hairlines instead of shadows
/// (cheap to draw on an old phone). Every control is at least 48 px high.
ThemeData withAppComponents(ThemeData base) {
  final scheme = base.colorScheme;
  final text = _appText(base.textTheme);
  const pill = StadiumBorder();
  const buttonSize = Size(64, 48);
  const buttonPadding = EdgeInsets.symmetric(horizontal: 24, vertical: 12);

  OutlineInputBorder field(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(appFieldRadius),
        borderSide: BorderSide(color: color, width: width),
      );

  Color onSelection(Set<WidgetState> states) =>
      states.contains(WidgetState.selected)
      ? scheme.onPrimary
      : scheme.onSurface;

  return base.copyWith(
    textTheme: text,
    appBarTheme: AppBarThemeData(
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: text.titleLarge,
      systemOverlayStyle: _systemBars(scheme),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: scheme.surfaceContainerLow,
      elevation: 0,
      // The picked tab is told by its filled icon and its colour.
      indicatorColor: Colors.transparent,
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          size: 24,
          color: states.contains(WidgetState.selected)
              ? scheme.primary
              : scheme.onSurfaceVariant,
        ),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? text.labelMedium?.copyWith(
                color: scheme.primary,
                fontWeight: FontWeight.w700,
              )
            : text.labelMedium?.copyWith(color: scheme.onSurfaceVariant),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: buttonSize,
        padding: buttonPadding,
        shape: pill,
        textStyle: text.labelLarge,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: buttonSize,
        padding: buttonPadding,
        shape: pill,
        foregroundColor: scheme.onSurface,
        side: BorderSide(color: scheme.outline),
        textStyle: text.labelLarge,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: const Size(48, 48),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        shape: pill,
        textStyle: text.labelLarge,
      ),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: scheme.surfaceContainerLow,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: field(scheme.outline),
      enabledBorder: field(scheme.outline),
      disabledBorder: field(scheme.outlineVariant),
      focusedBorder: field(scheme.primary, 2),
      errorBorder: field(scheme.error),
      focusedErrorBorder: field(scheme.error, 2),
      errorMaxLines: 4,
      helperMaxLines: 4,
    ),
    chipTheme: base.chipTheme.copyWith(
      color: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? scheme.primary
            : scheme.surfaceContainerLow,
      ),
      labelStyle: text.labelLarge?.copyWith(
        color: WidgetStateColor.resolveWith(onSelection),
      ),
      side: WidgetStateBorderSide.resolveWith(
        (states) => BorderSide(
          color: states.contains(WidgetState.selected)
              ? scheme.primary
              : scheme.outlineVariant,
        ),
      ),
      shape: pill,
      showCheckmark: false,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
    ),
    cardTheme: CardThemeData(
      color: scheme.surfaceContainerLow,
      elevation: 0,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(appCardRadius),
        side: BorderSide(color: scheme.outlineVariant),
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: scheme.surfaceContainerLow,
      modalBackgroundColor: scheme.surfaceContainerLow,
      dragHandleColor: scheme.outline,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: scheme.surfaceContainerLow,
      titleTextStyle: text.titleLarge,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
    ),
    datePickerTheme: DatePickerThemeData(
      backgroundColor: scheme.surfaceContainerLow,
      rangePickerBackgroundColor: scheme.surface,
      rangePickerSurfaceTintColor: scheme.surface,
      rangeSelectionBackgroundColor: Color.alphaBlend(
        scheme.primary.withValues(alpha: 0.24),
        scheme.surface,
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(
      iconColor: scheme.onSurface,
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(appFieldRadius),
        side: BorderSide(color: scheme.outlineVariant),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: scheme.inverseSurface,
      contentTextStyle: text.bodyMedium?.copyWith(
        color: scheme.onInverseSurface,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(appFieldRadius),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: scheme.outlineVariant,
      space: 1,
      thickness: 1,
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(foregroundColor: scheme.onSurface),
    ),
    listTileTheme: ListTileThemeData(iconColor: scheme.onSurfaceVariant),
  );
}

/// Readable icons in the phone's status bar and navigation bar, over the app's own colours.
SystemUiOverlayStyle _systemBars(ColorScheme scheme) {
  final icons = scheme.brightness == Brightness.light
      ? Brightness.dark
      : Brightness.light;
  return SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarBrightness: scheme.brightness,
    statusBarIconBrightness: icons,
    systemNavigationBarColor: scheme.surfaceContainerLow,
    systemNavigationBarIconBrightness: icons,
  );
}

/// Bold headings, compact enough for a phone. Material spaces small text for Roboto; DM Sans
/// is wide enough without it.
TextTheme _appText(TextTheme text) {
  TextStyle? bold(TextStyle? style, double size) => style?.copyWith(
    fontSize: size,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.15,
  );
  TextStyle? plain(TextStyle? style) => style?.copyWith(letterSpacing: 0);
  return text.copyWith(
    displaySmall: bold(text.displaySmall, 34),
    headlineLarge: bold(text.headlineLarge, 30),
    headlineMedium: bold(text.headlineMedium, 26),
    headlineSmall: bold(text.headlineSmall, 21),
    titleLarge: text.titleLarge?.copyWith(
      fontSize: 20,
      fontWeight: FontWeight.w700,
    ),
    titleMedium: plain(text.titleMedium),
    titleSmall: plain(text.titleSmall),
    bodyLarge: plain(text.bodyLarge),
    bodyMedium: plain(text.bodyMedium),
    bodySmall: plain(text.bodySmall),
    labelLarge: plain(text.labelLarge),
    labelMedium: plain(text.labelMedium),
    labelSmall: plain(text.labelSmall),
  );
}
