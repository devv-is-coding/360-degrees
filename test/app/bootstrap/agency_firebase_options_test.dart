import 'package:dgte_degrees/app/bootstrap/agency_firebase_options.dart';
import 'package:dgte_degrees/core/agency/agency.dart';
import 'package:dgte_degrees/core/agency/current_agency.dart';
import 'package:dgte_degrees/firebase_options.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

/// Another agency than the one `flutterfire` wrote its file for.
const _another = Agency(
  id: 'another',
  name: 'Another Agency',
  shortName: 'Another',
  openedYear: 1999,
  apiDomain: 'another.example.com',
  appId: 'com.example.another',
  downloadPage: null,
  uptodownPage: null,
  landingAddress: 'https://www.another.example.com',
  firebaseAndroidAppId: '1:1:android:aa',
  firebaseIosAppId: '1:1:ios:bb',
  firebaseIosClientId: '1-c.apps.googleusercontent.com',
  primaryColor: Color(0xFF005500),
  accentColor: Color(0xFF0000AA),
);

void main() {
  const android = DefaultFirebaseOptions.android;
  const ios = DefaultFirebaseOptions.ios;

  test('on Android Firebase starts as the agency\'s own app', () {
    final options = firebaseOptionsOf(_another, android);

    expect(options.appId, '1:1:android:aa');
    expect(options.projectId, android.projectId);
    expect(options.apiKey, android.apiKey);
  });

  test('on iOS too, with its own bundle and client id', () {
    final options = firebaseOptionsOf(_another, ios);

    expect(options.appId, '1:1:ios:bb');
    expect(options.iosBundleId, 'com.example.another');
    expect(options.iosClientId, '1-c.apps.googleusercontent.com');
    expect(options.projectId, ios.projectId);
  });

  test('the app starts as the agency in use', () {
    // Tests run as Android.
    expect(agencyFirebaseOptions.appId, currentAgency.firebaseAndroidAppId);
  });
}
