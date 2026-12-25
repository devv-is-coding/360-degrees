import 'package:dgte_degrees/core/agency/agency.dart';
import 'package:dgte_degrees/core/agency/current_agency.dart';
import 'package:dgte_degrees/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// What Firebase starts with. The landing page is the only web build, and starts none.
FirebaseOptions get agencyFirebaseOptions =>
    firebaseOptionsOf(currentAgency, DefaultFirebaseOptions.currentPlatform);

/// Every agency's app is one app in the platform's shared Firebase project: `flutterfire`
/// wrote what they share ([shared]), and the agency's folder has the ids of its own app.
@visibleForTesting
FirebaseOptions firebaseOptionsOf(Agency agency, FirebaseOptions shared) =>
    shared.iosBundleId == null
    ? shared.copyWith(appId: agency.firebaseAndroidAppId)
    : shared.copyWith(
        appId: agency.firebaseIosAppId,
        iosClientId: agency.firebaseIosClientId,
        iosBundleId: agency.appId,
      );
