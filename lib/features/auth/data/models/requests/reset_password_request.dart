class ResetPasswordRequest {
  final String email;
  final String otp;
  final String password;

  const ResetPasswordRequest({
    required this.email,
    required this.otp,
    required this.password,
  });

  factory ResetPasswordRequest.fromJson(Map<String, dynamic> json) {
    return ResetPasswordRequest(
      email: json['email'],
      otp: json['otp'],
      password: json['password'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'otp': otp,
      'password': password,
    };
  }
}
