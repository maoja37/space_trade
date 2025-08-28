import 'package:injectable/injectable.dart';
import 'package:space_trade_test/core/network/endpoints.dart';
import 'package:space_trade_test/core/network/network_provider.dart';
import 'package:space_trade_test/features/auth/data/models/login_model.dart';
import 'package:space_trade_test/features/auth/data/models/requests/login_complete_request.dart';
import 'package:space_trade_test/features/auth/data/models/requests/login_initiate_request.dart';
import 'package:space_trade_test/features/auth/data/models/requests/reset_password_request.dart';
import 'package:space_trade_test/features/auth/data/models/requests/signup_complete_request.dart';
import 'package:space_trade_test/features/auth/data/models/response/forgot_password_response.dart';
import 'package:space_trade_test/features/auth/data/models/response/signup_intiate_response.dart';

abstract class AuthRemoteDatasources {
  Future<SignupIntiateResponse> loginInitiate(LoginRequest request);
  Future<LoginModel> loginComplete(LoginCompleteRequest request);
  Future<SignupIntiateResponse> signupInitiate(String email);
  Future<LoginModel> signupComplete(SignUpCompleteRequest request);
  Future<ForgotPasswordResponse> forgotPassword(String email);
  Future<String> resetPassword(ResetPasswordRequest request);
}

@LazySingleton(as: AuthRemoteDatasources)
class AuthRemoteDatasourcesImpl implements AuthRemoteDatasources {
  final NetworkProvider _networkProvider = NetworkProviderImpl();
  @override
  Future<SignupIntiateResponse> loginInitiate(LoginRequest request) async {
    final response = await _networkProvider.call(
      path: Endpoints.loginInitiate,
      method: RequestMethod.post,
      body: request.toJson(),
    );
    final res = SignupIntiateResponse.fromJson(response?.data);
    return res;
  }

  @override
  Future<LoginModel> loginComplete(LoginCompleteRequest request) async {
    final response = await _networkProvider.call(
      path: Endpoints.loginComplete,
      method: RequestMethod.post,
      body: request.toJson(),
    );
    final loginModel = LoginModel.fromJson(response?.data);
    return loginModel;
  }

  @override
  Future<SignupIntiateResponse> signupInitiate(String email) async {
    final response = await _networkProvider.call(
      path: Endpoints.signUpInitiate,
      method: RequestMethod.post,
      body: {'email': email},
    );

    final res = SignupIntiateResponse.fromJson(response?.data);

    return res;
  }

  @override
  Future<LoginModel> signupComplete(SignUpCompleteRequest request) async {
    final response = await _networkProvider.call(
      path: Endpoints.signUpComplete,
      method: RequestMethod.post,
      body: request.toJson(),
    );
    final loginModel = LoginModel.fromJson(response?.data);
    return loginModel;
  }

  @override
  Future<ForgotPasswordResponse> forgotPassword(String email) async {
    final response = await _networkProvider.call(
      path: Endpoints.forgotPassword,
      method: RequestMethod.post,
      body: {'email': email},
    );

    final res = ForgotPasswordResponse.fromJson(response?.data);
    return res;
  }

  @override
  Future<String> resetPassword(ResetPasswordRequest request) async {
    final response = await _networkProvider.call(
      path: Endpoints.resetPassword,
      method: RequestMethod.post,
      body: request.toJson(),
    );
    final message = response?.data['message'] as String;
    return message;
  }
}
