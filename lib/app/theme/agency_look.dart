// Made by `dart run tool/agency.dart use dumaguete`: change agencies/dumaguete/agency.yaml.

// These are the constants that `AppPalette.light` and the like name.
// ignore_for_file: use_named_constants

import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:material_ui/material_ui.dart';

/// The agency's colours in light and dark mode.
const AppPalette agencyLightPalette = AppPalette(
  paper: Color(0xFFF8F6F1),
  lowest: Color(0xFFFFFFFF),
  card: Color(0xFFFDFCFA),
  high: Color(0xFFF0ECE3),
  highest: Color(0xFFE8E3D7),
  outline: Color(0xFF7C878B),
  ink: Color(0xFF1B3343),
  muted: Color(0xFF56646A),
  gold: Color(0xFF8A5F2B),
  ring: Color(0xFFDDBF86),
  line: Color(0xFFE4DED2),
  mist: Color(0xFFEEF0EC),
  mustard: Color(0xFFE2A548),
  teal: Color(0xFF2F7A6E),
  wheat: Color(0xFFF7DB9A),
  sun: [Color(0xFFE3A04B), Color(0xFFCB644C)],
  sea: [Color(0xFF2F7A85), Color(0xFF1C4F63)],
  grove: [Color(0xFF627D5E), Color(0xFF2B4944)],
);

const AppPalette agencyDarkPalette = AppPalette(
  paper: Color(0xFF0F1B24),
  lowest: Color(0xFF0A141B),
  card: Color(0xFF16252F),
  high: Color(0xFF213440),
  highest: Color(0xFF2A3E4B),
  outline: Color(0xFF76868F),
  ink: Color(0xFFF3EFE6),
  muted: Color(0xFFABB7BC),
  gold: Color(0xFFE0B77A),
  ring: Color(0xFF6E5B3B),
  line: Color(0xFF2B3B46),
  mist: Color(0xFF1A2A34),
  mustard: Color(0xFFE2A548),
  teal: Color(0xFF6FB7AA),
  wheat: Color(0xFFF7DB9A),
  sun: [Color(0xFFE3A04B), Color(0xFFCB644C)],
  sea: [Color(0xFF2F7A85), Color(0xFF1C4F63)],
  grove: [Color(0xFF627D5E), Color(0xFF2B4944)],
);

/// The corner radius of cards and photos.
const double appCardRadius = 20;

/// The corner radius of text fields and small surfaces.
const double appFieldRadius = 14;

/// The corner radius of sheets, dialogs and the photo at the top of Explore.
const double appSheetRadius = 28;

/// The corner radius of the landing page's cards.
const double landingCardRadius = 14;

/// The shape of buttons, chips and the search bar.
const OutlinedBorder appButtonShape = StadiumBorder();

/// The names of the fonts in agencies/dumaguete/fonts, as their licences call them.
const String textFontName = 'DM Sans';
const String accentFontName = 'Fraunces';
