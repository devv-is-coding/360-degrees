import 'package:dgte_degrees/app/router/app_redirect.dart';
import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/app_config/app_config.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_config_fixture.dart';

AsyncValue<AppConfig> configWith(List<String> features) =>
    AsyncData(AppConfig.fromJson(appConfigDataWith({'features': features})));

const signedOut = AsyncData<SessionState>(SignedOut());
const signedIn = AsyncData<SessionState>(SignedIn('t1'));

void main() {
  final all = configWith(['catalog', 'bookings', 'notifications']);

  String? redirect(
    AppRoute route, {
    AsyncValue<AppConfig>? config,
    AsyncValue<SessionState> session = signedOut,
  }) => appRedirect(path: route.path, config: config ?? all, session: session);

  test('waits on the startup screen until config and session are ready', () {
    expect(
      appRedirect(
        path: AppRoute.explore.path,
        config: const AsyncLoading(),
        session: signedOut,
      ),
      AppRoute.startup.path,
    );
    expect(
      appRedirect(
        path: AppRoute.explore.path,
        config: all,
        session: const AsyncLoading(),
      ),
      AppRoute.startup.path,
    );
    expect(
      appRedirect(
        path: AppRoute.startup.path,
        config: AsyncError(StateError('x'), StackTrace.empty),
        session: signedOut,
      ),
      isNull,
    );
  });

  test('startup and root go to the first tab the customer can open', () {
    expect(redirect(AppRoute.startup), AppRoute.explore.path);
    expect(redirect(AppRoute.root), AppRoute.explore.path);
    expect(
      redirect(AppRoute.root, config: configWith([])),
      AppRoute.account.path,
    );
    expect(
      redirect(
        AppRoute.root,
        config: configWith(['bookings']),
        session: signedIn,
      ),
      AppRoute.bookings.path,
    );
    expect(
      redirect(AppRoute.root, config: configWith(['bookings'])),
      AppRoute.account.path,
    );
  });

  test('hidden feature route redirects home', () {
    expect(
      redirect(AppRoute.notifications, config: configWith(['catalog'])),
      AppRoute.root.path,
    );
    expect(
      redirect(AppRoute.explore, config: configWith([])),
      AppRoute.root.path,
    );
  });

  test('token-only route while signed out goes to sign-in', () {
    expect(redirect(AppRoute.bookings), '/sign-in?from=%2Fbookings');
    expect(redirect(AppRoute.notifications), '/sign-in?from=%2Fnotifications');
    expect(
      redirect(AppRoute.accountDevices),
      '/sign-in?from=%2Faccount%2Fdevices',
    );
  });

  test('signing in returns to where the customer was', () {
    String? after(String? from, [String path = '/sign-in']) =>
        appRedirect(path: path, from: from, config: all, session: signedIn);

    expect(after('/bookings'), '/bookings');
    expect(after('/bookings', '/sign-in/new'), '/bookings');
    expect(after(null), AppRoute.account.path);
  });

  test('it returns only to the app own screens', () {
    for (final from in [
      'https://evil.example',
      '//evil.example',
      'bookings',
      '/nowhere',
      '/sign-in/new',
      '/startup',
      '/',
      '',
    ]) {
      expect(
        appRedirect(
          path: '/sign-in',
          from: from,
          config: all,
          session: signedIn,
        ),
        AppRoute.account.path,
        reason: from,
      );
    }
  });

  test('allowed routes stay', () {
    expect(redirect(AppRoute.explore), isNull);
    expect(redirect(AppRoute.account), isNull);
    expect(redirect(AppRoute.signIn), isNull);
    expect(redirect(AppRoute.bookings, session: signedIn), isNull);
  });

  test('an unknown path is left to the router', () {
    expect(
      appRedirect(path: '/nowhere', config: all, session: signedOut),
      isNull,
    );
  });

  test('a screen inside a tab needs what its tab needs', () {
    expect(
      appRedirect(path: '/bookings/BK-1', config: all, session: signedOut),
      '/sign-in?from=%2Fbookings%2FBK-1',
    );
    expect(
      appRedirect(
        path: '/explore/island-hopping',
        config: configWith(['bookings']),
        session: signedIn,
      ),
      AppRoute.root.path,
    );
  });

  test('booking a listing needs the plan and a customer', () {
    final form = AppRoute.bookPath('hotel-palwa');
    expect(form, '/explore/hotel-palwa/book');
    expect(AppRoute.forPath(form), AppRoute.book);
    expect(AppRoute.forPath('/explore/book'), AppRoute.explore);
    expect(
      appRedirect(path: form, config: all, session: signedOut),
      '/sign-in?from=%2Fexplore%2Fhotel-palwa%2Fbook',
    );
    expect(
      appRedirect(path: '/sign-in', from: form, config: all, session: signedIn),
      form,
    );
    expect(
      appRedirect(
        path: form,
        config: configWith(['catalog']),
        session: signedIn,
      ),
      AppRoute.root.path,
    );
  });

  test('a customer keeps their bookings when the plan loses the feature', () {
    final plan = configWith(['catalog']);
    expect(
      redirect(AppRoute.bookings, config: plan, session: signedIn),
      isNull,
    );
    expect(isTabAvailable(AppRoute.bookings, plan.value!), isFalse);
    expect(isTabAvailable(AppRoute.bookings, all.value!), isTrue);
    expect(
      redirect(AppRoute.root, config: configWith([]), session: signedIn),
      AppRoute.account.path,
    );
  });

  test('a path that only starts like a route is not that route', () {
    expect(AppRoute.forPath('/bookings/BK-1'), AppRoute.bookings);
    expect(AppRoute.forPath('/bookingsx'), isNull);
    expect(AppRoute.forPath('/'), AppRoute.root);
  });
}
