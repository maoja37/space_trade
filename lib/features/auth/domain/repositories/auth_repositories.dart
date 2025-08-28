import 'package:fpdart/fpdart.dart';
import 'package:space_trade_test/core/network/api_error.dart';
import 'package:space_trade_test/features/auth/data/models/login_model.dart';
import 'package:space_trade_test/features/auth/data/models/requests/login_complete_request.dart';
import 'package:space_trade_test/features/auth/data/models/requests/login_initiate_request.dart';
import 'package:space_trade_test/features/auth/data/models/requests/reset_password_request.dart';
import 'package:space_trade_test/features/auth/data/models/requests/signup_complete_request.dart';
import 'package:space_trade_test/features/auth/data/models/response/forgot_password_response.dart';
import 'package:space_trade_test/features/auth/data/models/response/signup_intiate_response.dart';

abstract class AuthRepositories {
  Future<Either<ApiError, SignupIntiateResponse>> loginInitiate(LoginRequest request);
  Future<Either<ApiError, LoginModel>> loginComplete(LoginCompleteRequest request);
  Future<Either<ApiError, SignupIntiateResponse>> signupInitiate(String email);
  Future<Either<ApiError, LoginModel>> signupComplete(SignUpCompleteRequest request);
  Future<Either<ApiError, ForgotPasswordResponse>> forgotPassword(String email);
  Future<Either<ApiError, String>> resetPassword(ResetPasswordRequest request);
}
