class Endpoints {
  static const baseUrl = 'https://xyz.getspacetrade.com';
  static const loginInitiate = '$baseUrl/api/auth/login/initiate';
  static const loginComplete = '$baseUrl/api/auth/login/complete';
  static const signUpInitiate = '$baseUrl/api/auth/register/initiate';
  static const signUpComplete = '$baseUrl/api/auth/register/complete';
  static const forgotPassword = '$baseUrl/api/auth/password/forgot';
  static const resetPassword = '$baseUrl/api/auth/password/reset';
  static const me = '$baseUrl/api/auth/me';
}
