import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  // Without an entry the Flutter tool decides, and a Flutter that is not on the stable channel writes "true": the app then aborts on
  // Android 10 with "ASurfaceControl not found".
  test('HCPP is off in the Android manifest', () {
    final manifest = File('android/app/src/main/AndroidManifest.xml').readAsStringSync();
    final value = RegExp(r'android:name="io\.flutter\.embedding\.android\.EnableHcpp"\s+android:value="(\w+)"').firstMatch(manifest)?.group(1);
    expect(value, 'false');
  });
}
