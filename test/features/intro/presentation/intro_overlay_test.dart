import 'dart:async';

import 'package:dgte_degrees/app/theme/app_theme.dart';
import 'package:dgte_degrees/core/app_config/built_in_branding.dart';
import 'package:dgte_degrees/features/intro/data/intro_models.dart';
import 'package:dgte_degrees/features/intro/data/intro_preload.dart';
import 'package:dgte_degrees/features/intro/domain/intro_moment.dart';
import 'package:dgte_degrees/features/intro/presentation/intro_overlay.dart';
import 'package:dgte_degrees/features/intro/presentation/letter_reveal.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/agency_logo.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Counts its taps, and how often its state was made anew.
class _Home extends StatefulWidget {
  const _Home();

  static int made = 0;

  @override
  State<_Home> createState() => _HomeState();
}

class _HomeState extends State<_Home> {
  int _taps = 0;

  @override
  void initState() {
    super.initState();
    _Home.made++;
  }

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: () => setState(() => _taps++),
    child: Text('Home $_taps'),
  );
}

Future<IntroModels> _loadModels(WidgetTester tester) async =>
    (await tester.runAsync(() => IntroModels.load(rootBundle)))!;

Future<void> _open(
  WidgetTester tester,
  IntroPreload? preload, {
  bool lessMotion = false,
  Size size = const Size(400, 890),
  double textScale = 1,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  _Home.made = 0;
  await tester.pumpWidget(
    MaterialApp(
      theme: buildAppTheme(builtInBranding, Brightness.light),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(body: Center(child: _Home())),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          disableAnimations: lessMotion,
          textScaler: TextScaler.linear(textScale),
        ),
        child: IntroOverlay(
          preload: preload,
          branding: builtInBranding,
          child: child!,
        ),
      ),
    ),
  );
}

/// Lets a finished load reach the overlay and start its clock.
Future<void> _start(WidgetTester tester) async {
  await tester.pump();
  await tester.pump();
}

/// Lets [time] pass frame by frame, as on a phone.
Future<void> _play(WidgetTester tester, Duration time) async {
  const frame = Duration(milliseconds: 16);
  for (var passed = Duration.zero; passed < time; passed += frame) {
    await tester.pump(frame);
  }
}

final Finder _home = find.textContaining('Home');
final Finder _logo = find.byType(AgencyLogo);

void main() {
  testWidgets('plays, shows the name, and leaves the app as it was', (
    tester,
  ) async {
    final models = await _loadModels(tester);
    await _open(tester, IntroPreload(Future.value(models)));
    await _start(tester);

    expect(_home, findsNothing);
    await tester.pump(const Duration(seconds: 1));
    expect(tester.takeException(), isNull);
    await _play(tester, const Duration(milliseconds: 3200));
    expect(
      tester.widget<LetterReveal>(find.byType(LetterReveal)).text,
      builtInBranding.displayName,
    );
    expect(_home, findsNothing);

    await _play(
      tester,
      IntroMoment.leaving + const Duration(milliseconds: 200),
    );
    expect(_logo, findsNothing);
    expect(_home, findsOneWidget);
    expect(_Home.made, 1);
    expect(models.texture.debugDisposed, isTrue);
    await tester.tap(_home);
    await tester.pump();
    expect(find.text('Home 1'), findsOneWidget);
  });

  testWidgets('a tap skips the rest in half a second', (tester) async {
    final models = await _loadModels(tester);
    await _open(tester, IntroPreload(Future.value(models)));
    await _start(tester);
    await tester.pump(const Duration(milliseconds: 600));

    await tester.tapAt(const Offset(200, 400));
    await _play(tester, const Duration(milliseconds: 500));
    expect(_logo, findsNothing);
    expect(find.text('Home 0'), findsOneWidget);
    expect(models.texture.debugDisposed, isTrue);
  });

  testWidgets('does not play when the phone asks for less motion', (
    tester,
  ) async {
    final models = await _loadModels(tester);
    await _open(tester, IntroPreload(Future.value(models)), lessMotion: true);
    await _start(tester);

    expect(_logo, findsNothing);
    expect(_home, findsOneWidget);
    expect(models.texture.debugDisposed, isTrue);
  });

  testWidgets('opens the app at once when the models cannot be read', (
    tester,
  ) async {
    final loading = Completer<IntroModels>();
    await _open(tester, IntroPreload(loading.future));
    loading.completeError(const FormatException('broken'));
    await _start(tester);

    expect(_home, findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('does not keep anyone waiting for models that load slowly', (
    tester,
  ) async {
    final loading = Completer<IntroModels>();
    await _open(tester, IntroPreload(loading.future));
    await _start(tester);
    expect(_home, findsNothing);

    await tester.pump(IntroOverlay.patience);
    await tester.pump();
    expect(_home, findsOneWidget);

    // Too late to play: let go of at once.
    final models = await _loadModels(tester);
    loading.complete(models);
    await _start(tester);
    expect(models.texture.debugDisposed, isTrue);
  });

  testWidgets('is not there at all without a preload', (tester) async {
    await _open(tester, null);

    expect(_home, findsOneWidget);
    expect(_logo, findsNothing);
  });

  testWidgets('leaves nothing behind when the app closes halfway', (
    tester,
  ) async {
    final models = await _loadModels(tester);
    await _open(tester, IntroPreload(Future.value(models)));
    await _start(tester);
    await tester.pump(const Duration(seconds: 2));

    await tester.pumpWidget(const SizedBox());
    expect(models.texture.debugDisposed, isTrue);
  });

  for (final (name, size) in [
    ('a small phone', const Size(320, 480)),
    ('a phone lying down', const Size(890, 400)),
    ('a tablet', const Size(1024, 1366)),
  ]) {
    testWidgets('fits $name with large text', (tester) async {
      final models = await _loadModels(tester);
      await _open(
        tester,
        IntroPreload(Future.value(models)),
        size: size,
        textScale: 2,
      );
      await _start(tester);
      for (var i = 0; i < 11; i++) {
        await tester.pump(const Duration(milliseconds: 400));
        expect(tester.takeException(), isNull);
      }
    });
  }
}
