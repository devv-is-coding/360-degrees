import 'package:dgte_degrees/core/auth/device_name_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a device is called by its make and model', () {
    expect(joinMakeAndModel('Google', 'Pixel 8'), 'Google Pixel 8');
    expect(joinMakeAndModel('samsung', 'SM-A155F'), 'Samsung SM-A155F');
    expect(joinMakeAndModel('OnePlus', 'ONEPLUS A6013'), 'ONEPLUS A6013');
    expect(joinMakeAndModel('', ''), 'Phone');
  });
}
