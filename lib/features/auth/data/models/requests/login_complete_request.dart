class LoginCompleteRequest {
  final String email;
  final String authId;
  final String otp;

  const LoginCompleteRequest({
    required this.email,
    required this.authId,
    required this.otp,
  });

  factory LoginCompleteRequest.fromJson(Map<String, dynamic> json) {
    return LoginCompleteRequest(
      email: json['email'],
      authId: json['auth_id'],
      otp: json['otp'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'auth_id': authId,
      'otp': otp,
    };
  }
}
