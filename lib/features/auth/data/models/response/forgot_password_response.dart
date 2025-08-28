class ForgotPasswordResponse {
  final String? message;
  final String? otp;

  ForgotPasswordResponse({this.message, this.otp});

  factory ForgotPasswordResponse.fromJson(Map<String, dynamic> json) {
    return ForgotPasswordResponse(message: json['message'], otp: json['otp']);
  }

  Map<String, dynamic> toJson() {
    return {'message': message, 'otp': otp};
  }
}
