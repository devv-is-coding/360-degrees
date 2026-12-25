import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart';

import '../../tool/agency/agency_icons.dart';
import '../../tool/agency/agency_problem.dart';

void main() {
  group('the logo', () {
    Matcher refused(String why) => throwsA(
      isA<AgencyProblem>().having((e) => e.problems, 'problems', [
        contains(why),
      ]),
    );
    void check(List<int> bytes) =>
        AgencyIcons.checkLogo('logo_source.png', bytes);

    test('is refused when it is not really a PNG', () {
      final jpeg = encodeJpg(Image(width: 520, height: 520));

      expect(() => check(jpeg), refused('is not a PNG picture'));
      expect(() => check([]), refused('is not a PNG picture'));
    });

    test('is refused when it is not square, or too small', () {
      expect(
        () => check(encodePng(Image(width: 520, height: 600))),
        refused('is 520 x 600'),
      );
      expect(
        () => check(encodePng(Image(width: 200, height: 200))),
        refused('is 200 x 200'),
      );
    });

    test('is taken when square and large enough', () {
      expect(
        () => check(encodePng(Image(width: 520, height: 520))),
        returnsNormally,
      );
    });
  });

  group('the made pictures', () {
    late Directory project;
    File picture(String path) =>
        File('${project.path}/$path')..createSync(recursive: true);

    setUp(() {
      project = Directory.systemTemp.createTempSync('agency_icons_test');
      picture('web/favicon.png').writeAsStringSync('page');
      picture('android/app/src/main/res/mipmap-hdpi/ic_launcher.png')
          .writeAsStringSync('app');
      picture('ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon.png')
          .writeAsStringSync('iphone');
    });
    tearDown(() => project.deleteSync(recursive: true));

    test('keep their mark until one of them changes', () {
      final before = AgencyIcons.madeStamp(project.path);
      picture('web/index.html').writeAsStringSync('not a picture');
      expect(AgencyIcons.madeStamp(project.path), before);

      picture('ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon.png')
          .writeAsStringSync('another agency');
      expect(AgencyIcons.madeStamp(project.path), isNot(before));
    });

    test('have another mark when one is gone, or has another name', () {
      final before = AgencyIcons.madeStamp(project.path);
      picture('web/favicon.png').renameSync('${project.path}/web/icon.png');
      final renamed = AgencyIcons.madeStamp(project.path);
      expect(renamed, isNot(before));

      picture('web/icon.png').deleteSync();
      expect(AgencyIcons.madeStamp(project.path), isNot(renamed));
    });
  });
}
