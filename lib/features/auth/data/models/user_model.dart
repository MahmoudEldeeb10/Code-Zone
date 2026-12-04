import 'package:equatable/equatable.dart';

/// The logged-in student.
/// Equatable lets us compare two users by their values (used by the cubit
/// to avoid useless rebuilds, and by the tests).
class UserModel extends Equatable {
  const UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.governorate,
    required this.joinedAt,
  });

  final String id;
  final String fullName;
  final String email;
  final String phone;

  /// A key like 'cairo', not a display name.
  /// The screen translates it to Arabic or English.
  final String governorate;

  final DateTime joinedAt;

  /// NOTE: when the real backend is ready, these JSON keys may need changes.
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      fullName: json['full_name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      governorate: json['governorate'] as String,
      joinedAt: DateTime.parse(json['joined_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': fullName,
      'email': email,
      'phone': phone,
      'governorate': governorate,
      'joined_at': joinedAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
    id,
    fullName,
    email,
    phone,
    governorate,
    joinedAt,
  ];
}
