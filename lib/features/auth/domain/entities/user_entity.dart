import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String? photo;
  final String country;
  final String? dob;
  final int role;
  final String? emailVerifiedAt;
  final String? phoneVerifiedAt;
  final String? fcm;
  final String createdAt;
  final String updatedAt;
  final String? referrer;
  final int status;
  final String username;
  final String? pin;
  final String gender;
  final String? the2fa;

  const UserEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    this.photo,
    required this.country,
    this.dob,
    required this.role,
    this.emailVerifiedAt,
    this.phoneVerifiedAt,
    this.fcm,
    required this.createdAt,
    required this.updatedAt,
    this.referrer,
    required this.status,
    required this.username,
    required this.pin,
    required this.gender,
    this.the2fa,
  });

  @override
  List<Object?> get props => [
        id,
        firstName,
        lastName,
        email,
        phone,
        photo,
        country,
        dob,
        role,
        emailVerifiedAt,
        phoneVerifiedAt,
        fcm,
        createdAt,
        updatedAt,
        referrer,
        status,
        username,
        pin,
        gender,
        the2fa,
      ];
}
