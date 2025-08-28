class SignUpCompleteRequest {
  final String authId;
  final String email;
  final String otp;
  final String firstName;
  final String lastName;
  final String phone;
  final String username;
  final String? referrer;
  final String password;

  const SignUpCompleteRequest({
    required this.authId,
    required this.email,
    required this.otp,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.username,
    this.referrer,
    required this.password,
  });

  factory SignUpCompleteRequest.fromJson(Map<String, dynamic> json) {
    return SignUpCompleteRequest(
      authId: json['auth_id'],
      email: json['email'],
      otp: json['otp'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      phone: json['phone'],
      username: json['username'],
      referrer: json['referrer'],
      password: json['password'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'auth_id': authId,
      'email': email,
      'otp': otp,
      'first_name': firstName,
      'last_name': lastName,
      'phone': phone,
      'username': username,
      'referrer': referrer,
      'password': password,
    };
  }
}
