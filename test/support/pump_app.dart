import 'package:dgte_degrees/app/app.dart';
import 'package:dgte_degrees/core/app_config/app_config_provider.dart';
import 'package:dgte_degrees/core/appearance/saved_theme_mode_provider.dart';
import 'package:dgte_degrees/core/appearance/theme_mode_store_provider.dart';
import 'package:dgte_degrees/core/auth/device_name_provider.dart';
import 'package:dgte_degrees/core/auth/firebase_session_provider.dart';
import 'package:dgte_degrees/core/auth/token_store_provider.dart';
import 'package:dgte_degrees/core/config/app_environment.dart';
import 'package:dgte_degrees/core/config/app_environment_provider.dart';
import 'package:dgte_degrees/core/device/keep_awake_provider.dart';
import 'package:dgte_degrees/core/links/link_launcher_provider.dart';
import 'package:dgte_degrees/core/network/dio_provider.dart';
import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/core/time/clock_provider.dart';
import 'package:dgte_degrees/core/time/today_provider.dart';
import 'package:dgte_degrees/features/account/data/google_sign_in_available_provider.dart';
import 'package:dgte_degrees/features/account/data/transfer_store_provider.dart';
import 'package:dgte_degrees/features/app_update/data/app_release.dart';
import 'package:dgte_degrees/features/app_update/data/newer_release_provider.dart';
import 'package:dgte_degrees/features/catalog/presentation/map_tiles_provider.dart';
import 'package:dgte_degrees/features/check_in/presentation/stop_scanner_provider.dart';
import 'package:dgte_degrees/features/help/data/assistant_consent.dart';
import 'package:dgte_degrees/features/help/data/assistant_model_provider.dart';
import 'package:dgte_degrees/features/help/data/chat_room_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_config_fixture.dart';
import 'blank_tiles.dart';
import 'fake_api.dart';
import 'fake_assistant.dart';
import 'fake_chat_room.dart';
import 'fake_firebase_session.dart';
import 'fake_stop_scanner.dart';
import 'memory_app_config_cache.dart';
import 'memory_theme_mode_store.dart';
import 'memory_token_store.dart';
import 'memory_transfer_store.dart';
import 'test_container.dart';

/// Starts the whole app on [api], as a guest unless there is a [token], on a plan with
/// [features], on 18 December 2026.
/// [appConfig] answers `GET app-config` instead of those features.
/// The caller pumps on. Links opened outside the app land in [opened]; without [linksOpen]
/// they fail to open. Each time the screen is told to stay on or not lands in [awake].
Future<ProviderContainer> pumpApp(
  WidgetTester tester,
  FakeApi api, {
  List<String> features = const ['catalog', 'inventory'],
  Size size = const Size(400, 900),
  double textScale = 1,
  List<Uri>? opened,
  String? token,
  MemoryTokenStore? tokens,
  FakeFirebaseSession? firebase,
  MemoryTransferStore? transfers,
  bool googleSignIn = false,
  bool readOnly = false,
  MemoryAppConfigCache? configCache,
  List<FakeReply>? appConfig,
  List<BlankTiles>? maps,
  DateTime Function()? now,
  bool linksOpen = true,
  FakeChatRoom? chatRoom,
  FakeAssistantModel? assistant,
  MemoryAssistantConsentStore? consent,
  MemoryThemeModeStore? themeModes,
  ThemeMode savedThemeMode = ThemeMode.system,
  FakeStopScanner? scanner,
  List<bool>? awake,
  AppRelease? newerRelease,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

  api.on(
    'GET',
    'app-config',
    appConfig ??
        [
          FakeReply.json(200, {
            'data': appConfigDataWith({
              'features': features,
              if (readOnly)
                'agency': {
                  'name': 'Dumaguete Branch',
                  'status': 'paused',
                  'read_only': true,
                  'notice': 'The agency is paused.',
                },
            }),
          }),
        ],
  );
  final container = testContainer(
    overrides: [
      appEnvironmentProvider.overrideWithValue(
        AppEnvironment.fromValues(
          agencyDomain: 'dumaguete.devv-travels.world',
          isRelease: true,
        ),
      ),
      tokenStoreProvider.overrideWithValue(tokens ?? MemoryTokenStore(token)),
      firebaseSessionProvider.overrideWithValue(
        firebase ?? FakeFirebaseSession(),
      ),
      deviceNameProvider.overrideWith((ref) => 'Pixel 8'),
      transferStoreProvider.overrideWithValue(
        transfers ?? MemoryTransferStore(),
      ),
      googleSignInAvailableProvider.overrideWithValue(googleSignIn),
      appConfigCacheProvider.overrideWithValue(
        configCache ?? MemoryAppConfigCache(),
      ),
      themeModeStoreProvider.overrideWithValue(
        themeModes ?? MemoryThemeModeStore(),
      ),
      savedThemeModeProvider.overrideWithValue(savedThemeMode),
      chatRoomProvider.overrideWithValue(chatRoom ?? FakeChatRoom()),
      assistantModelProvider.overrideWithValue(
        assistant ?? FakeAssistantModel(),
      ),
      assistantConsentStoreProvider.overrideWithValue(
        consent ?? MemoryAssistantConsentStore(),
      ),
      todayProvider.overrideWithValue(CalendarDate.parse('2026-12-18')),
      clockProvider.overrideWithValue(
        now ?? () => DateTime.utc(2026, 12, 18, 4),
      ),
      mapTilesProvider.overrideWithValue(() {
        final tiles = BlankTiles();
        maps?.add(tiles);
        return tiles;
      }),
      stopScannerProvider.overrideWithValue(
        (scanner ?? FakeStopScanner()).build,
      ),
      keepAwakeProvider.overrideWithValue(({required on}) async {
        awake?.add(on);
      }),
      newerReleaseProvider.overrideWith((ref) async => newerRelease),
      linkLauncherProvider.overrideWithValue((link) async {
        opened?.add(link);
        return linksOpen;
      }),
    ],
  );
  container.read(dioProvider).httpClientAdapter = api;
  await tester.pumpWidget(
    UncontrolledProviderScope(container: container, child: const App()),
  );
  return container;
}

/// A `GET listings` answer with [items]; [next] is the next page's URL.
FakeReply listingsPage(List<Map<String, Object?>> items, {String? next}) =>
    FakeReply.json(200, {
      'data': items,
      'links': {'first': null, 'last': null, 'prev': null, 'next': next},
      'meta': {
        'current_page': 1,
        'last_page': 1,
        'per_page': 20,
        'total': items.length,
      },
    });
