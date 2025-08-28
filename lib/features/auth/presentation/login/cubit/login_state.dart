part of 'login_cubit.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial() = _Initial;

  const factory LoginState.loginInitiateLoading() = _LoginInitiateLoading;
  const factory LoginState.loginInitiateSuccess(SignupIntiateResponse response) = _LoginInitiateSuccess;
  const factory LoginState.loginInitiateError(String error) = _LoginInitiateError;

  const factory LoginState.loginCompleteLoading() = _LoginCompleteLoading;
  const factory LoginState.loginCompleteSuccess(LoginModel response) = _LoginCompleteSuccess;
  const factory LoginState.loginCompleteError(String error) = _LoginCompleteError;
}
