import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:space_trade_test/core/network/api_error.dart';
import 'package:space_trade_test/features/auth/data/datasources/auth_local_datasources.dart';
import 'package:space_trade_test/features/auth/data/datasources/auth_remote_datasources.dart';
import 'package:space_trade_test/features/auth/data/models/login_model.dart';
import 'package:space_trade_test/features/auth/data/models/requests/login_complete_request.dart';
import 'package:space_trade_test/features/auth/data/models/requests/login_initiate_request.dart';
import 'package:space_trade_test/features/auth/data/models/requests/reset_password_request.dart';
import 'package:space_trade_test/features/auth/data/models/requests/signup_complete_request.dart';
import 'package:space_trade_test/features/auth/data/models/response/forgot_password_response.dart';
import 'package:space_trade_test/features/auth/data/models/response/signup_intiate_response.dart';
import 'package:space_trade_test/features/auth/domain/repositories/auth_repositories.dart';

@LazySingleton(as: AuthRepositories)
class AuthRepositoriesImpl implements AuthRepositories {
  final AuthRemoteDatasources authRemoteDatasources;
  final AuthLocalDatasources authLocalDatasources;
  const AuthRepositoriesImpl({
    required this.authLocalDatasources,
    required this.authRemoteDatasources,
  });

  @override
  Future<Either<ApiError, LoginModel>> signupComplete(
    SignUpCompleteRequest request,
  ) async {
    try {
      final response = await authRemoteDatasources.signupComplete(request);
      await authLocalDatasources.saveToken(response.token);
      await authLocalDatasources.saveUserModel(response.user as UserModel);
      return Right(response);
    } on ApiError catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiError(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<ApiError, SignupIntiateResponse>> signupInitiate(String email) async {
    try {
      final response = await authRemoteDatasources.signupInitiate(email);
      return Right(response);
    } on ApiError catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiError(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<ApiError, ForgotPasswordResponse>> forgotPassword(String email) async {
    try {
      final response = await authRemoteDatasources.forgotPassword(email);
      return Right(response);
    } on ApiError catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiError(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<ApiError, LoginModel>> loginComplete(
    LoginCompleteRequest request,
  ) async {
    try {
      final response = await authRemoteDatasources.loginComplete(request);
      await authLocalDatasources.saveToken(response.token);
      await authLocalDatasources.saveUserModel(response.user as UserModel);
      return Right(response);
    } on ApiError catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiError(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<ApiError, SignupIntiateResponse>> loginInitiate(LoginRequest request) async {
    try {
      final response = await authRemoteDatasources.loginInitiate(request);
      return Right(response);
    } on ApiError catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiError(errorMessage: e.toString()));
    }
  
  }

  @override
  Future<Either<ApiError, String>> resetPassword(
    ResetPasswordRequest request,
  ) async {
    try {
      final response = await authRemoteDatasources.resetPassword(request);
      return Right(response);
    } on ApiError catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ApiError(errorMessage: e.toString()));
    }
  }
}
