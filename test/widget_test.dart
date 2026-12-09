import 'package:flutter_test/flutter_test.dart';
import 'package:lucidum_legalis/data/version.dart';

void main() {
  test('versions compare by major, minor and incremental parts', () {
    expect(Version.parse('1.2.3') > Version.parse('1.2.2'), isTrue);
    expect(Version.parse('1.3.0') > Version.parse('1.2.9'), isTrue);
    expect(Version.parse('2.0.0') > Version.parse('1.9.9'), isTrue);
    expect(Version.parse('1.2.3') > Version.parse('1.2.3'), isFalse);
  });
}
