
import 'package:space_trade_test/features/auth/domain/entities/login_entity.dart';
import 'package:space_trade_test/features/auth/domain/entities/user_entity.dart';


class LoginModel extends LoginEntity {
  const LoginModel({
    required super.token,
    required super.user,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      token: json['token'],
      user: UserModel.fromJson(json['user']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'user': (user as UserModel).toJson(),
    };
  }
}

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.email,
    required super.phone,
    super.photo,
    required super.country,
    super.dob,
    required super.role,
    super.emailVerifiedAt,
    super.phoneVerifiedAt,
    super.fcm,
    required super.createdAt,
    required super.updatedAt,
    super.referrer,
    required super.status,
    required super.username,
    required super.pin,
    required super.gender,
    super.the2fa,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      email: json['email'],
      phone: json['phone'],
      photo: json['photo'],
      country: json['country'],
      dob: json['dob'],
      role: json['role'],
      emailVerifiedAt: json['email_verified_at'],
      phoneVerifiedAt: json['phone_verified_at'],
      fcm: json['fcm'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      referrer: json['referrer'],
      status: json['status'],
      username: json['username'],
      pin: json['pin'] ?? '',
      gender: json['gender'] ?? '',
      the2fa: json['the2fa'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'phone': phone,
      'photo': photo,
      'country': country,
      'dob': dob,
      'role': role,
      'email_verified_at': emailVerifiedAt,
      'phone_verified_at': phoneVerifiedAt,
      'fcm': fcm,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'referrer': referrer,
      'status': status,
      'username': username,
      'pin': pin,
      'gender': gender,
      'the2fa': the2fa,
    };
  }
}
