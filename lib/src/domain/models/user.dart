import 'role.dart';

class User {
  final String id;
  final String name;
  final String email;
  final Role role;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'email': email,
    'role': role.toString(),
  };

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as String,
      name: map['name'] as String,
      email: map['email'] as String,
      role: Role.values.firstWhere(
        (r) => r.toString() == map['role'],
        orElse: () => Role.user,
      ),
    );
  }

  @override
  String toString() => '$name ($email) - ${role}';
}