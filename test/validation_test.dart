import 'package:test/test.dart';
import 'package:work_5/work_5.dart';

void main() {
  group('Валидация строк', () {
    test('Пустая строка - невалидна', () {
      expect(isValidString(''), false);
      expect(isValidString('   '), false);
    });
    
    test('Непустая строка - валидна', () {
      expect(isValidString('текст'), true);
      expect(isValidString('  текст  '), true);
    });
    
    test('null - невалиден', () {
      expect(isValidString(null), false);
    });
  });
  
  group('Валидация чисел', () {
    test('Число больше 0 - валидно', () {
      expect(isValidPositiveNumber(10.5), true);
      expect(isValidPositiveInt(5), true);
    });
    
    test('Число <= 0 - невалидно', () {
      expect(isValidPositiveNumber(0), false);
      expect(isValidPositiveNumber(-1), false);
      expect(isValidPositiveInt(0), false);
      expect(isValidPositiveInt(-5), false);
    });
  });
  
  group('Валидация email', () {
    test('Корректный email - валиден', () {
      expect(isValidEmail('user@example.com'), true);
    });
    
    test('Некорректный email - невалиден', () {
      expect(isValidEmail('user@'), false);
      expect(isValidEmail('user.com'), false);
      expect(isValidEmail(''), false);
    });
  });
}