import 'package:flutter_test/flutter_test.dart';
import 'package:calley/core/utils/validators.dart';

void main() {
  test('Validators test', () {
    expect(Validators.validateName(''), 'Name is required');
    expect(Validators.validateName('A'), 'Name must be at least 2 characters');
    expect(Validators.validateName('Swati'), null);

    expect(Validators.validateEmail('invalid'), 'Enter a valid email address');
    expect(Validators.validateEmail('swati@example.com'), null);

    expect(Validators.validatePassword('123'), 'Password must be at least 6 characters');
    expect(Validators.validatePassword('123456'), null);
  });
}
