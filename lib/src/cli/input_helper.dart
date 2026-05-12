import 'dart:io';
import 'package:work_5/work_5.dart';

class InputHelper {
  static String askString(String prompt, {bool required = true}) {
    while (true) {
      stdout.write('$prompt: ');
      final input = stdin.readLineSync() ?? '';
      
      if (!required) return input;
      
      if (isValidString(input)) {
        return input.trim();
      }
      print('Ошибка: поле не может быть пустым');
    }
  }
  
  static double askDouble(String prompt, {bool required = true}) {
    while (true) {
      stdout.write('$prompt: ');
      final input = stdin.readLineSync() ?? '';
      
      if (!required && input.isEmpty) return 0;
      
      try {
        final value = double.parse(input);
        if (isValidPositiveNumber(value)) {
          return value;
        }
        print('Ошибка: значение должно быть больше 0');
      } catch (_) {
        print('Ошибка: введите число');
      }
    }
  }
  
  static int askInt(String prompt, {bool required = true}) {
    while (true) {
      stdout.write('$prompt: ');
      final input = stdin.readLineSync() ?? '';
      
      if (!required && input.isEmpty) return 0;
      
      try {
        final value = int.parse(input);
        if (isValidPositiveInt(value)) {
          return value;
        }
        print('Ошибка: значение должно быть больше 0');
      } catch (_) {
        print('Ошибка: введите целое число');
      }
    }
  }
  
  static DateTime askDate(String prompt) {
    while (true) {
      stdout.write('$prompt (ГГГГ-ММ-ДД): ');
      final input = stdin.readLineSync() ?? '';
      
      try {
        final date = DateTime.parse(input);
        if (isValidDate(date)) {
          return date;
        }
        print('Ошибка: дата должна быть после 2020 года');
      } catch (_) {
        print('Ошибка: введите дату в формате ГГГГ-ММ-ДД');
      }
    }
  }
  
  static String askEmail(String prompt) {
    while (true) {
      final email = askString(prompt);
      if (isValidEmail(email)) {
        return email;
      }
      print('Ошибка: введите корректный email (содержит @ и .)');
    }
  }
  
  static Role askRole() {
    while (true) {
      stdout.write('Роль (admin/user): ');
      final input = stdin.readLineSync() ?? '';
      
      if (input.toLowerCase() == 'admin') return Role.admin;
      if (input.toLowerCase() == 'user') return Role.user;
      
      print('Ошибка: введите admin или user');
    }
  }
  
  static OrderStatus askStatus() {
    while (true) {
      print('\nСтатусы:');
      print('1 - Ожидает');
      print('2 - В процессе');
      print('3 - Выполнен');
      print('4 - Отменён');
      stdout.write('Выберите статус (1-4): ');
      
      final input = stdin.readLineSync() ?? '';
      
      switch (input) {
        case '1': return OrderStatus.pending;
        case '2': return OrderStatus.inProgress;
        case '3': return OrderStatus.completed;
        case '4': return OrderStatus.cancelled;
        default: print('Ошибка: выберите 1-4');
      }
    }
  }
}