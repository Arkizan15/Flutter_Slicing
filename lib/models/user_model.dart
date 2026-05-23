import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final dynamic id; // Menggunakan dynamic karena Reqres berupa int dan Firebase berupa String UID
  final String email;
  final String username;
  final String firstName;
  final String lastName;
  final String avatar;
  final DateTime? timestamp;

  UserModel({
    required this.id,
    required this.email,
    this.username = '',
    this.firstName = '',
    this.lastName = '',
    this.avatar = '',
    this.timestamp,
  });

  // Factory untuk menangani response dari Reqres API
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      email: json['email'] ?? '',
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      avatar: json['avatar'] ?? '',
    );
  }

  // Factory untuk menangani data snapshot dari Firebase Firestore
  factory UserModel.fromMap(Map<String, dynamic> map) {
    final dynamic rawTimestamp = map['timestamp'];
    DateTime? parsedTimestamp;

    if (rawTimestamp is String) {
      parsedTimestamp = DateTime.tryParse(rawTimestamp);
    } else if (rawTimestamp is Timestamp) {
      parsedTimestamp = rawTimestamp.toDate();
    }

    return UserModel(
      id: map['id'],
      email: map['email'] ?? '',
      username: map['username'] ?? '',
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      avatar: map['avatar'] ?? '',
      timestamp: parsedTimestamp,
    );
  }

  // Konversi objek ke format JSON Reqres
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'first_name': firstName,
      'last_name': lastName,
      'avatar': avatar,
    };
  }

  // Konversi objek ke format Map Cloud Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'username': username,
      'firstName': firstName,
      'lastName': lastName,
      'avatar': avatar,
      'timestamp': timestamp?.toIso8601String(),
    };
  }

  String get fullName => firstName.isNotEmpty || lastName.isNotEmpty 
      ? '$firstName $lastName'.trim() 
      : username;
}