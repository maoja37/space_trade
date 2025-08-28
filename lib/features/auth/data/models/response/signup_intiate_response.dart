class SignupIntiateResponse {
  final String? token;
  final String? id;

  SignupIntiateResponse({this.token, this.id});

  factory SignupIntiateResponse.fromJson(Map<String, dynamic> json) {
    return SignupIntiateResponse(
      token: json['token'],
      id: json['id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'id': id,
    };
  }
}
