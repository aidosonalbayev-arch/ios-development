import 'package:flutter/foundation.dart';

class UserData {
  final String name;
  final String email;
  final String password;
  final String city;
  bool notifications;

  UserData({
    required this.name,
    required this.email,
    required this.password,
    required this.city,
    required this.notifications,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'city': city,
      'notifications': notifications,
    };
  }

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      password: json['password'] ?? '',
      city: json['city'] ?? '',
      notifications: json['notifications'] ?? true,
    );
  }
}

final ValueNotifier<UserData?> currentUser = ValueNotifier(null);
